From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-card-tools: init at 0.0.12
Date: Fri, 29 Jul 2022 05:23:58 +0000
Message-ID: <183578.rc932878309@nixpkgs.nixlore.dev>
In-Reply-To: <183578.patch.4024ac355868@nixpkgs.nixlore.dev>
References: <183578@nixpkgs.nixlore.dev> <183578.patch.4024ac355868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183578#discussion_r932878309
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/openpgp-card-tools/default.nix b/pkgs/tools/security/openpgp-card-tools/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, stdenv
> +, rustPlatform
> +, fetchCrate
> +, pkg-config
> +, pcsclite
> +, nettle
> +, PCSC
> +, darwin

Drop this line, as it's no longer needed.
