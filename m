From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: init package and module at 0.22.1
Date: Sun, 22 Oct 2023 22:25:25 +0000
Message-ID: <258030.rc1367979354@nixpkgs.nixlore.dev>
In-Reply-To: <258030.patch.d65c44534598@nixpkgs.nixlore.dev>
References: <258030@nixpkgs.nixlore.dev> <258030.patch.d65c44534598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258030#discussion_r1367979354
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "An organizer for your porn, written in Go.";
> +    homepage = "https://stashapp.cc/";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ halfdrie ];
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.all;
    mainProgram = "stash";
```
