From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fritzing: added meta.mainProgram
Date: Mon, 15 May 2023 16:41:52 +0000
Message-ID: <232059.rc1194089642@nixpkgs.nixlore.dev>
In-Reply-To: <232059.patch.4342c180316b@nixpkgs.nixlore.dev>
References: <232059@nixpkgs.nixlore.dev> <232059.patch.4342c180316b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232059#discussion_r1194089642
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -82,4 +82,5 @@ stdenv.mkDerivation rec {
>      maintainers = with maintainers; [ robberer muscaln ];
>      platforms = platforms.linux;
>    };
> +  Program = "Fritzing";

```
meta {
   mainProgram = "Fritzing";
}
```
