From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noisetorch: init
Date: Thu, 20 May 2021 19:17:13 +0000
Message-ID: <114015.rc636401611@nixpkgs.nixlore.dev>
In-Reply-To: <114015.rc588460872@nixpkgs.nixlore.dev>
References: <114015@nixpkgs.nixlore.dev> <114015.rc588460872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114015#discussion_r636401611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noisetorch.nix b/nixos/modules/programs/noisetorch.nix
> @@ -0,0 +1,25 @@
> [...]
> +  options.programs.noisetorch = {
> +    enable = mkEnableOption "noisetorch + setcap wrapper";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.noisetorch;
> +      description = ''
> +        The package to use.

Please expand description
```suggestion
        The noisetorch package to use.
```
