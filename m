From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon-tweaks: init at 1.0.1
Date: Sat, 18 Sep 2021 14:48:45 +0000
Message-ID: <138428.rc711599917@nixpkgs.nixlore.dev>
In-Reply-To: <138428.patch.f126efd82027@nixpkgs.nixlore.dev>
References: <138428@nixpkgs.nixlore.dev> <138428.patch.f126efd82027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138428#discussion_r711599917
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pantheon-tweaks.nix b/nixos/modules/programs/pantheon-tweaks.nix
> @@ -0,0 +1,19 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;
> +
> +{
> +  meta = {
> +    maintainers = lib.teams.pantheon.members;

```suggestion
    maintainers = teams.pantheon.members;
```
