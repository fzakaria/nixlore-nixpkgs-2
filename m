From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zthrottle: init
Date: Wed, 26 May 2021 18:09:42 +0000
Message-ID: <124523.rc640009804@nixpkgs.nixlore.dev>
In-Reply-To: <124523.patch.4fc765ed03ea@nixpkgs.nixlore.dev>
References: <124523@nixpkgs.nixlore.dev> <124523.patch.4fc765ed03ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124523#discussion_r640009804
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zthrottle/default.nix b/pkgs/tools/misc/zthrottle/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zthrottle";
> +  version = "git-2017-7-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "anko";
> +    repo = "zthrottle";

```suggestion
    repo = pname;
```
opinionated change :p
