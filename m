From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 08:39:43 +0000
Message-ID: <256226.rc1331252660@nixpkgs.nixlore.dev>
In-Reply-To: <256226.rc1331010939@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.rc1331010939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331252660
X-GitHub-Login: ElvishJerricco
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

@Mic92 I'm not sure what this would have to do with soft reboots?

I'll update the description
