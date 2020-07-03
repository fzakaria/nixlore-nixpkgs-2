From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Fri, 03 Jul 2020 19:18:36 +0000
Message-ID: <90280.rc449686814@nixpkgs.nixlore.dev>
In-Reply-To: <90280.patch.ee43e2f1eacf@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.patch.ee43e2f1eacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r449686814
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -315,7 +315,7 @@ in
>    systemd = handleTest ./systemd.nix {};
>    systemd-analyze = handleTest ./systemd-analyze.nix {};
>    systemd-binfmt = handleTestOn ["x86_64-linux"] ./systemd-binfmt.nix {};
> -  systemd-boot = handleTestOn ["x86_64-linux"] ./systemd-boot.nix {};
> +  systemd-boot = handleTestOn ./systemd-boot.nix {};

Should `handleTestOn` become `handleTest` ?
