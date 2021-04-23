From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Fri, 23 Apr 2021 05:48:49 +0000
Message-ID: <104457.rc618953161@nixpkgs.nixlore.dev>
In-Reply-To: <104457.rc616147021@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev> <104457.rc616147021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#discussion_r618953161
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/public-inbox.nix b/nixos/modules/services/mail/public-inbox.nix
> @@ -0,0 +1,569 @@
> [...]
> +    PrivateDevices = true;
> +    PrivateMounts = true;
> +    PrivateNetwork = mkDefault false;
> +    PrivateTmp = true;
> +    PrivateUsers = true;
> +    ProtectClock = true;
> +    ProtectControlGroups = true;
> +    ProtectHome = true;

Done. I've also added latest available options: `ProtectProc = "noaccess" ` and `ProcSubset = "pid";`
