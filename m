From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] your-editor: 1206 -> 1303
Date: Wed, 08 Dec 2021 18:05:27 +0000
Message-ID: <149675.rc765102629@nixpkgs.nixlore.dev>
In-Reply-To: <149675.patch.c8f0e7f79f35@nixpkgs.nixlore.dev>
References: <149675@nixpkgs.nixlore.dev> <149675.patch.c8f0e7f79f35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149675#discussion_r765102629
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
> @@ -22,8 +22,9 @@ stdenv.mkDerivation rec {
> [...]
>      license = with licenses; [ mit ];
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
>      maintainers = with maintainers; [ uniquepointer ];
>      mainProgram = "yed";
>    };
>  }
> +

```suggestion
```
