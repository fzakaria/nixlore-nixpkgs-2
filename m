From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneko: 1.2.sakura.5 -> 1.2.hanami.6, and change upstream
Date: Mon, 31 May 2021 10:06:04 +0000
Message-ID: <124579.rc642375291@nixpkgs.nixlore.dev>
In-Reply-To: <124579.patch.d5a782c1e04b@nixpkgs.nixlore.dev>
References: <124579@nixpkgs.nixlore.dev> <124579.patch.d5a782c1e04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124579#discussion_r642375291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
> @@ -1,12 +1,14 @@
> [...]
>    pname = "oneko";
> -  src = fetchurl {
> -    url = "http://www.daidouji.com/oneko/distfiles/oneko-${version_name}.tar.gz";
> -    sha256 = "2c2e05f1241e9b76f54475b5577cd4fb6670de058218d04a741a04ebd4a2b22f";
> +  src = fetchFromGitHub {
> +    owner = "IreneKnapp";
> +    repo = "oneko";
> +    rev = "${version_name}";

```suggestion
    rev = version_name;
```
