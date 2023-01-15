From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Sun, 15 Jan 2023 03:06:29 +0000
Message-ID: <210812.rc1070489525@nixpkgs.nixlore.dev>
In-Reply-To: <210812.patch.9bb888c9f822@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev> <210812.patch.9bb888c9f822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#discussion_r1070489525
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -291,7 +290,7 @@ let
>            # builds stuff in the VM, needs more juice
>            virtualisation.diskSize = 8 * 1024;
>            virtualisation.cores = 8;
> -          virtualisation.memorySize = 1536;
> +          virtualisation.memorySize = 2048;

I had to increase the memory because the test was crashing while doing something with the NixOS manual.
I'm not sure if it's related to this specific test or more general
