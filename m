From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 05:22:23 +0000
Message-ID: <256226.rc1331010939@nixpkgs.nixlore.dev>
In-Reply-To: <256226.patch.9a0f523372cf@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.patch.9a0f523372cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331010939
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -49,9 +56,49 @@ in
>  
>  {
>  
> +  options.testing = {
> +
> +    initrdBackdoor = lib.mkEnableOption (lib.mdDoc ''

Can this be used to test soft-reboots? It would be cool if the description would also mention when to use this feature.
