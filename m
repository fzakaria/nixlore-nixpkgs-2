From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/minidlna: add options for user and group
Date: Sun, 01 Dec 2024 21:50:26 +0000
Message-ID: <176433.rc1865026583@nixpkgs.nixlore.dev>
In-Reply-To: <176433.patch.144f1edb62d4@nixpkgs.nixlore.dev>
References: <176433@nixpkgs.nixlore.dev> <176433.patch.144f1edb62d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176433#discussion_r1865026583
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
> @@ -107,6 +109,20 @@ in
>      };
>    };
>  
> +  options.services.minidlna.user = mkOption {
> +    type = types.str;
> +    default = defaultUser;
> +    example = "yourUser";
> +    description = lib.mdDoc "Overrides the default user used to run MiniDLNA.  Skips the creation of the default `${defaultUser}` user.";

```suggestion
    description = "Overrides the default user used to run MiniDLNA.  Skips the creation of the default `${defaultUser}` user.";
```
