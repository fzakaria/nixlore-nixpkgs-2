From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `dhcpServerStaticLeaseConfig` option
Date: Wed, 10 Nov 2021 21:26:43 +0000
Message-ID: <145183.rc746997734@nixpkgs.nixlore.dev>
In-Reply-To: <145183.rc746993897@nixpkgs.nixlore.dev>
References: <145183@nixpkgs.nixlore.dev> <145183.rc746993897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145183#discussion_r746997734
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -28,10 +28,12 @@ import ./make-test-python.nix ({pkgs, ...}: {
>                DHCPServer = true;
>                Address = "10.0.0.1/24";
>              };
> -            dhcpServerConfig = {
> -              PoolOffset = 100;
> -              PoolSize = 1;
> -            };

Agreed, that makes sense. At the moment, however, it doesn't work at all 😐.
