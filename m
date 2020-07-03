From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asls: init at 0.4.0
Date: Fri, 03 Jul 2020 22:02:14 +0000
Message-ID: <91133.rc449710930@nixpkgs.nixlore.dev>
In-Reply-To: <91133.patch.a45b66e3d921@nixpkgs.nixlore.dev>
References: <91133@nixpkgs.nixlore.dev> <91133.patch.a45b66e3d921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91133#discussion_r449710930
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/asls/default.nix b/pkgs/development/tools/misc/asls/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "asls";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/saulecabrera/asls/releases/download/v0.3.0/bin.tar.gz";

To simplify updates:
```suggestion
    url = "https://github.com/saulecabrera/asls/releases/download/v${version}/bin.tar.gz";
```
