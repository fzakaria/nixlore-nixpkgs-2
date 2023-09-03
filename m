From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dae,nixos/dae: 0.2.4 -> 0.3.0
Date: Sun, 03 Sep 2023 03:44:22 +0000
Message-ID: <252978.rc1314088164@nixpkgs.nixlore.dev>
In-Reply-To: <252978.patch.ec0755d5f74a@nixpkgs.nixlore.dev>
References: <252978@nixpkgs.nixlore.dev> <252978.patch.ec0755d5f74a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252978#discussion_r1314088164
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
> @@ -1,41 +1,159 @@
> [...]
> +      config = mkOption {
> +        type = types.str;
> +        default = ''
> +          global{}
> +          routing{}
> +        '';
> +        description = mdDoc ''
> +          Config text for dae.

```suggestion
          Config text for dae.
          
          See <https://github.com/daeuniverse/dae/blob/main/example.dae>.
```
