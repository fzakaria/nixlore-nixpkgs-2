From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 2022-04-20 -> 2022-11-07 and build from source
Date: Thu, 24 Nov 2022 12:26:26 +0000
Message-ID: <156621.rc1031454764@nixpkgs.nixlore.dev>
In-Reply-To: <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
References: <156621@nixpkgs.nixlore.dev> <156621.patch.c3853b4745ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156621#discussion_r1031454764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -1,62 +1,61 @@
> [...]
> +        [Unit]
> +        Description=Deadd Notification Center
> +        PartOf=graphical-session.target
> +
> +        [Service]
> +        Type=dbus
> +        BusName=org.freedesktop.Notifications
> +        ExecStart=$out/bin/deadd-notification-center

Then this workaround would also disappear.
