From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 30 Jul 2023 11:27:00 +0000
Message-ID: <246169.rc1278552935@nixpkgs.nixlore.dev>
In-Reply-To: <246169.rc1278551800@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev> <246169.rc1278551800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#discussion_r1278552935
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -50,12 +50,12 @@ in
> [...]
> +    version = "29.1";
>      variant = "mainline";
>      src = fetchFromSavannah {
>        repo = "emacs";
> -      rev = "29.1-rc1";
> -      hash = "sha256-p0lBSKsHrFwYTqO5UVIF/PgiqwdhYQE4oUVcPtd+gsU=";
> +      rev = "29.1";
> +      hash = "1k6jkyyb9g0dsd4nf93hdf9d6nq7a0sqz26q6ls42c04zi7v9319";

Or:
`nix store prefetch-file "https://git.savannah.gnu.org/cgit/emacs.git/snapshot/emacs-29.1.tar.gz"`
Downloaded 'https://git.savannah.gnu.org/cgit/emacs.git/snapshot/emacs-29.1.tar.gz' to '/nix/store/3j07pifs2kh5yap9vky4vk3z4hfhcxc1-emacs-29.1.tar.gz' (hash '`sha256-KYy0T/wEMEE0NdiIjzVQB1vTkmtwJGdJ0w28tLyf0sw=`').
