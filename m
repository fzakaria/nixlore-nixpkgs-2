From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `programs.ecryptfs` for mount wrappers
Date: Fri, 27 Jan 2023 00:11:43 +0000
Message-ID: <190944.rc1088464795@nixpkgs.nixlore.dev>
In-Reply-To: <190944.patch.5d778d1f030a@nixpkgs.nixlore.dev>
References: <190944@nixpkgs.nixlore.dev> <190944.patch.5d778d1f030a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190944#discussion_r1088464795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ecryptfs.nix b/nixos/modules/programs/ecryptfs.nix
> @@ -0,0 +1,31 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.programs.ecryptfs;
> +
> +in {
> +  options.programs.ecryptfs = {
> +    enable = mkEnableOption "ecryptfs setuid mount wrappers";

```suggestion
    enable = mkEnableOption (lib.mdDoc "ecryptfs setuid mount wrappers");
```
