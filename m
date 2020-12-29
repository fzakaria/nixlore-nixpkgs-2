From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add randomizedDelaySec, persistent options to nix-gc and auto-upgrade
Date: Tue, 29 Dec 2020 21:11:13 +0000
Message-ID: <107805.rc549848182@nixpkgs.nixlore.dev>
In-Reply-To: <107805.patch.79ffa884209b@nixpkgs.nixlore.dev>
References: <107805@nixpkgs.nixlore.dev> <107805.patch.79ffa884209b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107805#discussion_r549848182
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -63,13 +63,16 @@ in {
> [...]
> -        default = "04:40";
>          type = types.str;
> +        default = "daily";
> +        example = "04:40";
>          description = ''
> -          Specification (in the format described by
> +          How often or when upgrade occurs. For most desktop and server systems
> +          a sufficient trimming frequency is once a day.


```suggestion
          a sufficient upgrade frequency is once a day.
```
