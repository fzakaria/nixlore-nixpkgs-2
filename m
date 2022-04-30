From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Sat, 30 Apr 2022 16:40:56 +0000
Message-ID: <169966.rc862374512@nixpkgs.nixlore.dev>
In-Reply-To: <169966.rc862089845@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.rc862089845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862374512
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-host.nix b/nixos/modules/virtualisation/vmware-host.nix
> @@ -0,0 +1,182 @@
> [...]
> +  in
> +  [
> +    (mkVmwareSymlink "pkexec")
> +    (mkVmwareSymlink "mount")
> +    (mkVmwareSymlink "umount")
> +    (mkVmwareSymlink "vmware-vmx")
> +  ];
> +

or instead of manually doing these, run https://github.com/nix-community/nixpkgs-fmt
