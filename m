From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 03 Jan 2023 18:05:54 +0000
Message-ID: <208780.rc1060831821@nixpkgs.nixlore.dev>
In-Reply-To: <208780.rc1060820887@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev> <208780.rc1060820887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#discussion_r1060831821
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -226,6 +226,38 @@ in
> [...]
> +            ProtectSystem = true;
> +            ProtectHome = true;
> +            PrivateTmp = true;
> +            PrivateDevices = true;
> +            PrivateUsers = false;
> +            ProtectHostname = true;
> +            ProtectClock = true;
> +            ProtectKernelTunables = false;

I have not heard of it.
I can only check it in practice.
