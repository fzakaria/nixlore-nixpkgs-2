From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Fri, 29 Apr 2022 19:29:00 +0000
Message-ID: <169966.rc862089388@nixpkgs.nixlore.dev>
In-Reply-To: <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev> <169966.patch.59e6af3dc14f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#discussion_r862089388
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  hardeningDisable = [ "pic" ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  enableParallelBuilding = true;
> +
> +  prePatch = ''
> +

Hello, first of all thank you very much for the PR, I was actually quite eager to have vmware available for NixOS.

Either way, there is no need for those leading blank lines.
