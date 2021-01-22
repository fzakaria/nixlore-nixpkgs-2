From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Fri, 22 Jan 2021 03:58:34 +0000
Message-ID: <110433.rc562373333@nixpkgs.nixlore.dev>
In-Reply-To: <110433.patch.85007d94fbf4@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.patch.85007d94fbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r562373333
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroid/default.nix b/pkgs/games/freedroid/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A clone of the classic game 'Paradroid' on Commodore 64";
> +    homepage    = "https://github.com/ReinhardPrix/FreedroidClassic";
> +    license     = licenses.gpl2;
> +    maintainers = with maintainers; [ iblech ];
> +    platforms   = platforms.unix;
> +    broken      = stdenv.isDarwin;

```suggestion
    # Builds but fails to render to the screen at runtime.
    broken      = stdenv.isDarwin;
```
