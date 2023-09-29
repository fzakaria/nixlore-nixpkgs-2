From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Fri, 29 Sep 2023 09:19:12 +0000
Message-ID: <256407.rc1341119128@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1337885955@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1337885955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1341119128
X-GitHub-Login: Ma27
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

Done!
