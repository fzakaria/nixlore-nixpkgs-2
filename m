From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realvnc-vnc-viewer: 6.21.406 -> 6.21.920
Date: Mon, 08 Nov 2021 12:42:33 +0000
Message-ID: <145062.rc744687478@nixpkgs.nixlore.dev>
In-Reply-To: <145062.patch.da324abf24bb@nixpkgs.nixlore.dev>
References: <145062@nixpkgs.nixlore.dev> <145062.patch.da324abf24bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145062#discussion_r744687478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/realvnc-vnc-viewer/default.nix b/pkgs/tools/admin/realvnc-vnc-viewer/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +      sha256 = "1qghc5380h4b2pczksmky3kcffz5wn9shw033w4f969wl96p31fz";
>      };
>      "i686-linux" = fetchurl {
>        url = "https://www.realvnc.com/download/file/viewer.files/VNC-Viewer-${version}-Linux-x86.rpm";
> -      sha256 = "1rlxfiqymi1licn2spyiqa00kiwzhdr0pkh7vv3ai6gb9f6phk31";
> +      sha256 = "034iwqxpqhnm6i292fakva7vkwrrzamwcvbm7xyccpd54adj0grn";
>      };
>    }.${stdenv.system};

This is missing an or throw unsupported system.
