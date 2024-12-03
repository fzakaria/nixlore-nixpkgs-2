From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Tue, 03 Dec 2024 17:19:37 +0000
Message-ID: <243137.rc1868119222@nixpkgs.nixlore.dev>
In-Reply-To: <243137.patch.5b038ce1937b@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.patch.5b038ce1937b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1868119222
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootcommander/package.nix b/pkgs/by-name/bo/bootcommander/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  libopenblt,
> +}:
> +
> +let
> +  pname = "bootcommander";
> +  version = "1.15.00";
> +in
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
