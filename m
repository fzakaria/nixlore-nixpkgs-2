From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: init at 0.1.1
Date: Tue, 28 Jun 2022 19:30:40 +0000
Message-ID: <179425.rc908868190@nixpkgs.nixlore.dev>
In-Reply-To: <179425.rc908563163@nixpkgs.nixlore.dev>
References: <179425@nixpkgs.nixlore.dev> <179425.rc908563163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179425#discussion_r908868190
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/phylactery.nix b/nixos/modules/services/web-apps/phylactery.nix
> @@ -0,0 +1,44 @@
> [...]
> +let cfg = config.services.phylactery;
> +in {
> +  options.services.phylactery = {
> +    enable = mkEnableOption "Whether to enable Phylactery server.";
> +
> +    host = mkOption {
> +      type = types.str;
> +      default = "";

I think `localhost` would be clearer.
```suggestion
      type = types.str;
      default = "localhost";
```
