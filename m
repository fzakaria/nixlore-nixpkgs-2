From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dae,nixos/dae: 0.2.4 -> 0.3.0
Date: Sun, 03 Sep 2023 03:44:02 +0000
Message-ID: <252978.rc1314088102@nixpkgs.nixlore.dev>
In-Reply-To: <252978.patch.ec0755d5f74a@nixpkgs.nixlore.dev>
References: <252978@nixpkgs.nixlore.dev> <252978.patch.ec0755d5f74a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252978#discussion_r1314088102
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
> @@ -1,41 +1,159 @@
> [...]
> +      };
> +
> +      configFile = mkOption {
> +        type = types.path;
> +        default = "/etc/dae/config.dae";
> +        example = "/path/to/your/config.dae";
> +        description = mdDoc ''
> +          The path of dae config file, end with `.dae`.

How about adding a link for an example conf here?
```suggestion
          The path of dae config file, end with `.dae`.
          
          See <https://github.com/daeuniverse/dae/blob/main/example.dae>.
```
