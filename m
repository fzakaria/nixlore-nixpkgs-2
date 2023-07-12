From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volare: init at 1.8.1.0
Date: Wed, 12 Jul 2023 20:17:32 +0000
Message-ID: <242439.rc1261682168@nixpkgs.nixlore.dev>
In-Reply-To: <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
References: <242439@nixpkgs.nixlore.dev> <242439.patch.ebe9ae8ee4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242439#discussion_r1261682168
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -9,6 +9,7 @@
>  
>  , enableXWayland ? true
>  , dbusSupport ? true
> +, name ? "sway"

A PR to add `volare` should not be modifying other window managers' packages.  What is going on here?
