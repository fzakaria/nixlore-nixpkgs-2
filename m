From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anbox: drop kernel modules package
Date: Tue, 10 May 2022 20:03:16 +0000
Message-ID: <172374.rc869635039@nixpkgs.nixlore.dev>
In-Reply-To: <172374.rc869610030@nixpkgs.nixlore.dev>
References: <172374@nixpkgs.nixlore.dev> <172374.rc869610030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172374#discussion_r869635039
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

Yeah, that's what I gathered from looking at other PRs related to this as well.
