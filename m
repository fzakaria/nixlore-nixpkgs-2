From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrobs: 2022-10-06 -> 23-08-23
Date: Wed, 13 Sep 2023 21:03:43 +0000
Message-ID: <254660.rc1325075986@nixpkgs.nixlore.dev>
In-Reply-To: <254660.rc1322349046@nixpkgs.nixlore.dev>
References: <254660@nixpkgs.nixlore.dev> <254660.rc1322349046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254660#discussion_r1325075986
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
> @@ -5,14 +5,14 @@
> [...]
>    src = fetchFromSourcehut {
>      vc = "hg";
>      owner = "~scoopta";
>      repo = "wlrobs";
> -    rev = "78be323b25e1365f5c8f9dcba6938063ca10f71f";
> -    sha256 = "sha256-/VemJkk695BdSDsODmYIPdhPwggzIhBi/0m6P+AYfx0=";
> +    rev =  "f72d5cb3cbbd";
> +    sha256 = "1nf8pg45swjwacvdaraa6l7c24i95pqds3rbradllj8jgxvk88w6";

It's in the URL of the commit: https://hg.sr.ht/~scoopta/wlrobs/rev/f72d5cb3cbbd3983ae6cfd86cb1940be7372681c

I don't know about how `nix-prefetch-hg` does things, but it truncating commit IDs sounds like something worth raising a ticket about.
