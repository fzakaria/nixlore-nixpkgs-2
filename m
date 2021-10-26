From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Tue, 26 Oct 2021 00:24:46 +0000
Message-ID: <142891.rc736055685@nixpkgs.nixlore.dev>
In-Reply-To: <142891.rc735940635@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev> <142891.rc735940635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#discussion_r736055685
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/xmrig.nix b/nixos/modules/services/misc/xmrig.nix
> @@ -0,0 +1,67 @@
> [...]
> +with lib;
> +
> +{
> +  options = {
> +    services.xmrig = {
> +      enable = mkEnableOption "XMRig Mining Software.";
> +
> +      package = mkOption {

Ah I missed that. Sounds good :+1:
