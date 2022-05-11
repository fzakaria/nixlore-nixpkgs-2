From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: drop kernel modules package
Date: Wed, 11 May 2022 11:03:16 +0000
Message-ID: <172374.rc870166364@nixpkgs.nixlore.dev>
In-Reply-To: <172374.rc869610030@nixpkgs.nixlore.dev>
References: <172374@nixpkgs.nixlore.dev> <172374.rc869610030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172374#discussion_r870166364
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
> @@ -73,9 +73,6 @@ in
>  
>      environment.systemPackages = with pkgs; [ anbox ];
>  
> -    boot.kernelModules = [ "ashmem_linux" "binder_linux" ];

Hopefully an anbox user can support with that.
