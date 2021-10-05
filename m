From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 05 Oct 2021 00:15:55 +0000
Message-ID: <138811.rc721799490@nixpkgs.nixlore.dev>
In-Reply-To: <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.patch.a425421e28e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r721799490
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/htop.nix b/nixos/modules/programs/htop.nix
> @@ -0,0 +1,58 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [
> +      cfg.package
> +    ];
> +
> +    environment.etc."htoprc".text = ''
> +      # Global htop configuration
> +      # To change set: programs.htop.config.KEY = VALUE;

```suggestion
      # To change set: programs.htop.settings.KEY = VALUE;
```
