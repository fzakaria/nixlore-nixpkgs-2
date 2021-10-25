From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmrig: init
Date: Mon, 25 Oct 2021 20:28:45 +0000
Message-ID: <142891.rc735940635@nixpkgs.nixlore.dev>
In-Reply-To: <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
References: <142891@nixpkgs.nixlore.dev> <142891.patch.46180e407e52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142891#discussion_r735940635
X-GitHub-Login: ratsclub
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

@aanderse I added this attribute because one can use `xmrig` or `xmrig-mo` which is a fork of `xmrig`.
