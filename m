From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 04 Aug 2021 04:30:13 +0000
Message-ID: <129432.rc682277980@nixpkgs.nixlore.dev>
In-Reply-To: <129432.rc682153513@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.rc682153513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r682277980
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +          Group = "aesmd";
> +
> +          WorkingDirectory = "/var/opt/aesmd";
> +          RuntimeDirectory = "aesmd";
> +          RuntimeDirectoryMode = "0755";
> +          ReadWritePaths = [ "/var/opt/aesmd" ];
> +
> +          # Hardening

Upstream probably don't care as much about adding them because they might target some old redhat linux that does not have those hardening options yet.
