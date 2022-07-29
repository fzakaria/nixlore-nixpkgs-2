From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argparse: init at 2.6
Date: Fri, 29 Jul 2022 20:12:23 +0000
Message-ID: <183713.rc933587137@nixpkgs.nixlore.dev>
In-Reply-To: <183713.patch.017cfa4a631b@nixpkgs.nixlore.dev>
References: <183713@nixpkgs.nixlore.dev> <183713.patch.017cfa4a631b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183713#discussion_r933587137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/argparse/default.nix b/pkgs/development/libraries/argparse/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "argparse";
> +  version = "2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "p-ranav";
> +    repo = "${pname}";

```suggestion
    repo = "argparse";
```
