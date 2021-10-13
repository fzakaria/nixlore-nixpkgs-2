From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xstow: init on 1.0.2
Date: Wed, 13 Oct 2021 16:30:24 +0000
Message-ID: <141416.rc728245359@nixpkgs.nixlore.dev>
In-Reply-To: <141416.patch.bc21b6e58bde@nixpkgs.nixlore.dev>
References: <141416@nixpkgs.nixlore.dev> <141416.patch.bc21b6e58bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141416#discussion_r728245359
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xstow/default.nix b/pkgs/tools/misc/xstow/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  buildInputs = [
> +    ncurses
> +  ];
> +
> +  meta = with lib; {
> +    description = "A replacement of GNU Stow written in C++";
> +    homepage = "http://xstow.sourceforge.com";

```suggestion
    homepage = "http://xstow.sourceforge.net";
```
