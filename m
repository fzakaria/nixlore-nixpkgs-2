From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 07 Jul 2021 20:32:44 +0000
Message-ID: <129432.rc665687379@nixpkgs.nixlore.dev>
In-Reply-To: <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev> <129432.patch.319c9ae5821f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#discussion_r665687379
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sgx.nix b/nixos/modules/security/sgx.nix
> @@ -0,0 +1,167 @@
> [...]
> +          ProtectHome = true;
> +          ProtectKernelLogs = true;
> +          ProtectKernelModules = true;
> +          ProtectKernelTunables = true;
> +          ProtectHostname = true;
> +          ProtectProc = "invisible";
> +          ProtectSystem = "strict";
> +          RestrictAddressFamilies = [ "AF_UNIX" ];

Does aesmd not also accept tcp connections? Does it not also do attestation with Intel over the internet? (Might be wrong about the latter one)
