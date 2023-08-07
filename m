From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Mon, 07 Aug 2023 12:05:41 +0000
Message-ID: <246923.rc1285774699@nixpkgs.nixlore.dev>
In-Reply-To: <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev> <246923.patch.0b97d33041cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#discussion_r1285774699
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/mandoc.nix b/nixos/modules/misc/mandoc.nix
> @@ -36,28 +38,166 @@ in {
> [...]
> +                You may also manually specify dimensions as `NNxNN`, width by
> +                height in millimetres. If an unknown value is encountered, letter
> +                is used. Output pages default to letter sized and are rendered in
> +                the Times font family, 11-point. Margins are calculated as 1/9 the
> +                page length and width. Line-height is 1.4m.
> +              '';
> +            };
> +            style = lib.mkOption {

```suggestion
            output.style = lib.mkOption {
```
