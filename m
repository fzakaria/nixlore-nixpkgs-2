From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weston: 11.0.2 -> 12.0.1; clean up; adopt
Date: Fri, 26 May 2023 03:47:28 +0000
Message-ID: <234061.rc1206210655@nixpkgs.nixlore.dev>
In-Reply-To: <234061.patch.d4ef336af46a@nixpkgs.nixlore.dev>
References: <234061@nixpkgs.nixlore.dev> <234061.patch.d4ef336af46a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234061#discussion_r1206210655
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,47 +1,58 @@
> [...]
> +, pangoSupport ? true, pango
> +, pipewireSupport ? true, pipewire
> +, rdpSupport ? true, freerdp
> +, remotingSupport ? true, gst_all_1
> +, vaapiSupport ? true, libva
> +, vncSupport ? true, aml, neatvnc, pam
> +, webpSupport ? true, libwebp
> +, xwaylandSupport ? true, libXcursor, xwayland

missing option for `doc` support
