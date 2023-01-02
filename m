From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shim: init at 15.7
Date: Mon, 02 Jan 2023 22:50:05 +0000
Message-ID: <208808.rc1060205098@nixpkgs.nixlore.dev>
In-Reply-To: <208808.patch.7576a5ba0786@nixpkgs.nixlore.dev>
References: <208808@nixpkgs.nixlore.dev> <208808.patch.7576a5ba0786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208808#discussion_r1060205098
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shim/default.nix b/pkgs/tools/misc/shim/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "gnu-efi";
> +    rev = "03670e14f263ad571bf0f39dffa9b8d23535f4d3";
> +    hash = "sha256-iw+cwaceMaHILmbQXVXOFxlsLWGv0M+x7aVzc8puTDA=";
> +  };
> +
> +  postPatch = ''
> +    set -x
> +    cp -a ''${gnu_efi_src}/* gnu-efi/

I wonder if we could have linked this rather than cp'd
