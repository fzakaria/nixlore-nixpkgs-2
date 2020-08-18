From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 10:40:59 +0000
Message-ID: <95746.rc472083880@nixpkgs.nixlore.dev>
In-Reply-To: <95746.patch.a299fc23515d@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.patch.a299fc23515d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472083880
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
> @@ -18,13 +18,15 @@ let
> [...]
> +          ssh-authorized-keys:
> +            - ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIB5L7Xuh49VS5VQheFE7VDmXKH0BOnB1R0avAE91QgOB root@test
>        EOF
> 
>        cat << EOF > $out/iso/meta-data
>        instance-id: iid-local01
>        local-hostname: "test"
> -      public-keys:

No idea why this is no longer picked up. The schema of this file is unclear.
