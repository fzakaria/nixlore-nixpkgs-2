From: "dritter" <dritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enpass: 6.6.1.809 -> 6.8.5.1173
Date: Thu, 24 Nov 2022 15:10:25 +0000
Message-ID: <202274.rc1031617754@nixpkgs.nixlore.dev>
In-Reply-To: <202274.rc1031461508@nixpkgs.nixlore.dev>
References: <202274@nixpkgs.nixlore.dev> <202274.rc1031461508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202274#discussion_r1031617754
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -32,12 +32,17 @@ let
> [...]
>      pango
>      curl
>      libuuid
>      cups
> +    xcbutilwm.out         # libxcb-icccm.so.4
> +    xcbutilimage.out      # libxcb-image.so.0
> +    xcbutilkeysyms.out    # libxcb-keysyms.so.1
> +    xcbutilrenderutil.out # libxcb-render-util.so.0

No, you are right. Removed it.
