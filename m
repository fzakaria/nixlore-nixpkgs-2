From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Wed, 27 Sep 2023 00:28:32 +0000
Message-ID: <256407.rc1337901877@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1337885955@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1337885955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1337901877
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -27,10 +55,43 @@ in {
> [...]
> +          order = [
> +            "uptime"
> +            "banner"
> +          ];
> +        }
> +        ```
> +
> +        makes sure that `uptime` is placed before `banner` in the motd.

I guess it could be a bit more extensive actually, this feels a bit too short now, but I think you get the idea :)
