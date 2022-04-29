From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Fri, 29 Apr 2022 19:29:49 +0000
Message-ID: <169966.rc862089845@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.3e8e52bb91d0@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.3e8e52bb91d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862089845
X-GitHub-Login: AtilaSaraiva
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

Here too.
