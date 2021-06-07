From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Mon, 07 Jun 2021 13:07:38 +0000
Message-ID: <126050.rc646570303@nixpkgs.nixlore.dev>
In-Reply-To: <126050.rc646545444@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev> <126050.rc646545444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#discussion_r646570303
X-GitHub-Login: est31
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

@jtojnar seems everything still works even with perl removed.
