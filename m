From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Thu, 26 Jan 2023 10:24:50 +0000
Message-ID: <212666.rc1087653335@nixpkgs.nixlore.dev>
In-Reply-To: <212666.patch.3e8d593acd90@nixpkgs.nixlore.dev>
References: <212666@nixpkgs.nixlore.dev> <212666.patch.3e8d593acd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212666#discussion_r1087653335
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -12,6 +12,9 @@
>    "workspace-indicator@gnome-shell-extensions.gcampax.github.com" = "workspace-indicator";
>    "horizontal-workspace-indicator@tty2.io" = "workspace-indicator-2";
>  
> +  "floating-panel@aylur" = "floating-panel";
> +  "floating-panel-usedbymyself@wpism" = "floating-panel-2";

I did not manage to find any source repository for the second one (its EGO still links the original). It generally looks rather fishy, so I suggest deleting it setting it to `null` instead. Maybe with a small comment
