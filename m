From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manticore: init module
Date: Thu, 03 Nov 2022 17:02:53 +0000
Message-ID: <197193.rc1013184645@nixpkgs.nixlore.dev>
In-Reply-To: <197193.patch.cf52591a0a17@nixpkgs.nixlore.dev>
References: <197193@nixpkgs.nixlore.dev> <197193.patch.cf52591a0a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197193#discussion_r1013184645
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/manticore.nix b/nixos/modules/services/search/manticore.nix
> @@ -0,0 +1,78 @@
> [...]
> +          ProtectKernelModules = true;
> +          ProtectKernelTunables = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [ "@system-service" "~@privileged" ];
> +          RestrictRealtime = true;
> +          LockPersonality = true;
> +          MemoryDenyWriteExecute = true;
> +          UMask = "0066";

global read?
