From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.6 -> 248.3
Date: Tue, 18 May 2021 09:21:56 +0000
Message-ID: <123476.rc634201680@nixpkgs.nixlore.dev>
In-Reply-To: <123476.patch.cd3fc12adc75@nixpkgs.nixlore.dev>
References: <123476@nixpkgs.nixlore.dev> <123476.patch.cd3fc12adc75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123476#discussion_r634201680
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -221,6 +216,16 @@ stdenv.mkDerivation {
>  
>          # journalctl --grep requires libpcre so lets provide it
>          { name = "libpcre2-8.so.0"; pkg = pcre2; }
> +
> +        # TODO: Support for TPM2 in systemd-cryptsetup, systemd-repart and systemd-cryptenroll

Also need to look into this...
