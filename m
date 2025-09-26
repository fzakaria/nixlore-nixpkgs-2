From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Fri, 26 Sep 2025 17:02:24 +0000
Message-ID: <207108.rc2382961048@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.5dddc10db996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r2382961048
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nix-monitored.nix b/nixos/modules/programs/nix-monitored.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +let
> +  cfg = config.nix.monitored;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.ners ];
> +
> +  options.nix.monitored = with lib; {

```suggestion
  options.nix.monitored = {
```

Use `lib` where necessary.
