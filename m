From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxing-cpp: 1.1.1 -> 1.2.0
Date: Fri, 14 Jan 2022 03:20:12 +0000
Message-ID: <154975.rc784482078@nixpkgs.nixlore.dev>
In-Reply-To: <154975.patch.84d39618cb41@nixpkgs.nixlore.dev>
References: <154975@nixpkgs.nixlore.dev> <154975.patch.84d39618cb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154975#discussion_r784482078
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zxing-cpp/default.nix b/pkgs/development/libraries/zxing-cpp/default.nix
> @@ -3,25 +3,36 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-N2FTzsjxm3EE5Wqz7xt+FS4zQ60Ow4WbdX6Eo08ktek=";
> +    hash = "sha256-M565VNKhSmYFmCMEI9UFuHWNZWeHrf9qzZkMAw9LUr4=";
>    };
>  
> +  patches = [
> +    # adapted from https://github.com/nu-book/zxing-cpp/commit/8db14eeead45e0f1961532f55061d5e4dd0f78be

Hum, I'm not always happy with vendored patches on nixpkgs tree.

Can't you use `fetchpatch` to pick this patch?

What is the difference between the patch you are including here and the one you linked in this comment?
