From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add discardPolicy option
Date: Tue, 18 May 2021 10:20:00 +0000
Message-ID: <107728.rc634244945@nixpkgs.nixlore.dev>
In-Reply-To: <107728.patch.b922fa959b06@nixpkgs.nixlore.dev>
References: <107728@nixpkgs.nixlore.dev> <107728.patch.b922fa959b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107728#discussion_r634244945
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -114,6 +114,18 @@ let
> [...]
> +        default = null;
> +        example = "once";
> +        type = types.nullOr (types.enum ["once" "pages" "both" ]);
> +        description = ''
> +        Specify the discard policy for the swap device. If "once", then the whole swap space is
> +        discarded at swapon invocation. If "pages", asynchronous discard on freed pages is performed,
> +        before returning to the available pages pool. With "both", both policies are activated.  See
> +        swapon(8) for more information.

```suggestion
          Specify the discard policy for the swap device. If "once", then the
          whole swap space is discarded at swapon invocation. If "pages",
          asynchronous discard on freed pages is performed, before returning to
          the available pages pool. With "both", both policies are activated.
          See swapon(8) for more information.
```
indentation
