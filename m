From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add randomizedDelaySec, persistent options to nix-gc and auto-upgrade
Date: Tue, 29 Dec 2020 21:10:11 +0000
Message-ID: <107805.rc549847933@nixpkgs.nixlore.dev>
In-Reply-To: <107805.patch.42afdbd4dfea@nixpkgs.nixlore.dev>
References: <107805@nixpkgs.nixlore.dev> <107805.patch.42afdbd4dfea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107805#discussion_r549847933
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -21,13 +21,45 @@ in
> [...]
>        dates = mkOption {
> -        default = "03:15";
>          type = types.str;
> +        default = "weekly";
> +        example = "3:15";
>          description = ''
> -          Specification (in the format described by
> +          How often or when upgrade occurs. For most desktop and server systems


```suggestion
          How often or when garbage collection is performed. For most desktop and server systems
```
