From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Thu, 27 Apr 2023 20:30:20 +0000
Message-ID: <227765.rc1179647101@nixpkgs.nixlore.dev>
In-Reply-To: <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1179647101
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/darling.nix b/nixos/modules/programs/darling.nix
> @@ -0,0 +1,27 @@
> [...]
> +      enable = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Whether to set up Darling, a Darwin/macOS compatibility layer
> +          for Linux.
> +        '';
> +      };

```suggestion
      enable = mkEnableOption (lib.mdDoc "Darling, a Darwin/macOS compatibility layer for Linux");
```
