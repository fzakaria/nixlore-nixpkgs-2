From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at v20201021.1
Date: Mon, 28 Dec 2020 02:51:25 +0000
Message-ID: <101893.rc549197320@nixpkgs.nixlore.dev>
In-Reply-To: <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
References: <101893@nixpkgs.nixlore.dev> <101893.patch.f95be690d278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101893#discussion_r549197320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eyewitness/default.nix b/pkgs/tools/security/eyewitness/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "eyewitness";
> +  version = "v20201021.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "FortyNorthSecurity";
> +    repo = "EyeWitness";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
