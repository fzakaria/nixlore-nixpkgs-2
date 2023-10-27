From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Fri, 27 Oct 2023 23:40:52 +0000
Message-ID: <258030.rc1375120708@nixpkgs.nixlore.dev>
In-Reply-To: <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.patch.fceab39de220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1375120708
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +let
> +  cfg = config.services.stash;
> +in
> +{
> +  options = {
> +    services.stash = {
> +      enable = mkEnableOption "An organizer for your porn, written in Go.";

```suggestion
      enable = mkEnableOption "an organizer for your porn, written in Go";
```

This will become "Whether to enable an organizer..."

https://github.com/NixOS/nixpkgs/blob/b428e0002d0020df87eedd6b9716870630fbba5d/lib/options.nix#L98-L105
