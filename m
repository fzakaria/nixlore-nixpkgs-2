From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Mon, 22 Feb 2021 00:52:05 +0000
Message-ID: <113940.rc579896574@nixpkgs.nixlore.dev>
In-Reply-To: <113940.patch.8b848a59b945@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.patch.8b848a59b945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r579896574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee-clef.nix b/nixos/modules/services/networking/bee-clef.nix
> @@ -14,21 +69,46 @@ in {
>  
>    options = {
>      services.bee-clef = {
> -      enable = mkEnableOption "clef external signer instance for Ethereum Swarm Bee";
> +
> +      package = mkOption {

```suggestion
      package = mkOption {
```
