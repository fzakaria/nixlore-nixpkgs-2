From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 11.0.0 -> 11.0.1
Date: Tue, 04 Apr 2023 17:57:21 +0000
Message-ID: <224684.rc1157590114@nixpkgs.nixlore.dev>
In-Reply-To: <224684.patch.bcf48fab52fa@nixpkgs.nixlore.dev>
References: <224684@nixpkgs.nixlore.dev> <224684.patch.bcf48fab52fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224684#discussion_r1157590114
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
> @@ -1,21 +1,25 @@
> [...]
>  , libjpeg, seatd, libxcb, libxkbcommon, mesa, mtdev, pam, udev, wayland
>  , wayland-protocols
>  , pipewire ? null, pango ? null, libunwind ? null, freerdp ? null, vaapi ? null
>  , libva ? null, libwebp ? null, xwayland ? null
>  # beware of null defaults, as the parameters *are* supplied by callPackage by default
> -, buildDemo ? false
> +, buildDemo ? true
> +, buildRemoting ? true, gst_all_1

Upstream  enabled build demo and remoting by default
