From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Mon, 13 Feb 2023 17:33:51 +0000
Message-ID: <209733.rc1104815869@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1098995187@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1098995187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1104815869
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  wrapQtAppsHook,
> +  libusb1,
> +  libyamlcpp,
> +  qtlocation,
> +  qtserialport,
> +  qttools,
> +  qtbase,
> +}:

We haven't standardised on a single formatting program, but there actually _is_ a specified formatting in this case, in the [Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-syntax):

> - Function formal arguments are written as:
> 
>   ```nix
>   { arg1, arg2, arg3 }:
>   ```
> 
>   but if they don't fit on one line they're written as:
> 
>   ```nix
>   { arg1, arg2, arg3
>   , arg4, ...
>   , # Some comment...
>     argN
>   }:
>   ```
