From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] add srapenne as maintainer
Date: Thu, 06 Oct 2022 16:17:27 +0000
Message-ID: <194484.rc989247327@nixpkgs.nixlore.dev>
In-Reply-To: <194484.patch.3f1785e1a930@nixpkgs.nixlore.dev>
References: <194484@nixpkgs.nixlore.dev> <194484.patch.3f1785e1a930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194484#discussion_r989247327
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "A fully functional terminal-based music player, library, and streaming audio server";
>      homepage = "https://musikcube.com/";
> -    maintainers = [ maintainers.aanderse ];
> +    maintainers = [ maintainers.aanderse maintainers.srapenne ];

```suggestion
    maintainers = with maintainers; [ aanderse srapenne ];
```

A good opportunity to make things neat.
