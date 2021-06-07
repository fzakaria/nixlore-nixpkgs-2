From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Mon, 07 Jun 2021 12:34:48 +0000
Message-ID: <126050.rc646545444@nixpkgs.nixlore.dev>
In-Reply-To: <126050.patch.59adc6c5387c@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev> <126050.patch.59adc6c5387c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#discussion_r646545444
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -1,5 +1,9 @@
> [...]
> +, lib
> +, fetchFromGitLab
> +, fetchpatch
> +, meson
> +, ninja
>  , pkg-config
>  , gettext
>  , perlPackages

Do we actually even still need perl?
