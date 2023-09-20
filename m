From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 10:24:08 +0000
Message-ID: <256226.rc1331411928@nixpkgs.nixlore.dev>
In-Reply-To: <256226.rc1331010939@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.rc1331010939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331411928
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

Yes. Please. Neither the commit message nor the module description explain why we need this option.
