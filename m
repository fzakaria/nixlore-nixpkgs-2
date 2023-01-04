From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Wed, 04 Jan 2023 15:29:02 +0000
Message-ID: <208614.rc1061603206@nixpkgs.nixlore.dev>
In-Reply-To: <208614.patch.309ed272be60@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev> <208614.patch.309ed272be60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#discussion_r1061603206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -291,7 +291,7 @@ let
>            # builds stuff in the VM, needs more juice
>            virtualisation.diskSize = 8 * 1024;
>            virtualisation.cores = 8;
> -          virtualisation.memorySize = 1536;
> +          virtualisation.memorySize = 2047;

Is there a reason this is just one MB shy of 2048?
