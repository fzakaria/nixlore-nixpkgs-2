From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 2022-04-20 -> 2022-11-07 and build from source
Date: Thu, 24 Nov 2022 12:24:55 +0000
Message-ID: <156621.rc1031453408@nixpkgs.nixlore.dev>
In-Reply-To: <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
References: <156621@nixpkgs.nixlore.dev> <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156621#discussion_r1031453408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -1,62 +1,61 @@
> [...]
> +
> +  description = "A haskell-written notification center for users that like a desktop with style";
> +  homepage = "https://github.com/phuhl/linux_notification_center";
> +  license = lib.licenses.bsd3;
> +  maintainers = with lib.maintainers; [ melkor333 sna ];
> +  platforms = lib.platforms.linux;
>  }
> +

Thats one final new line to much
