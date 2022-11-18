From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 18 Nov 2022 05:39:29 +0000
Message-ID: <180732.rc1026045362@nixpkgs.nixlore.dev>
In-Reply-To: <180732.patch.ff519d504c74@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.patch.ff519d504c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r1026045362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,228 @@
> [...]
> +  buildInputs = [
>      qtbase
> +    qtsvg
> +    qttools
>      qwt
> +    qscintilla
> +    kissfftFloat
> +    catch2_3

This is used for testing and should thus be in `checkInputs`.
