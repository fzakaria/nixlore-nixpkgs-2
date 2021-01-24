From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dysnomia: add types
Date: Sun, 24 Jan 2021 14:55:41 +0000
Message-ID: <110679.rc563304233@nixpkgs.nixlore.dev>
In-Reply-To: <110679.rc563289383@nixpkgs.nixlore.dev>
References: <110679@nixpkgs.nixlore.dev> <110679.rc563289383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110679#discussion_r563304233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dysnomia.nix b/nixos/modules/services/misc/dysnomia.nix
> @@ -103,30 +103,36 @@ in
> [...]
>          description = "An attribute set in which each attribute represents a machine property. Optionally, these values can be shell substitutions.";
> +        type = types.attrsOf types.str;
>          default = {};
>        };
>  
>        containers = mkOption {
>          description = "An attribute set in which each key represents a container and each value an attribute set providing its configuration properties";
> +        type = types.attrsOf types.attrs;

I think that would be more useful despite being complex.
