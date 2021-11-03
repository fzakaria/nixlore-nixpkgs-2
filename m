From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl-jstest: 2018-06-15 -> 20180114
Date: Wed, 03 Nov 2021 02:05:56 +0000
Message-ID: <143558.rc741574130@nixpkgs.nixlore.dev>
In-Reply-To: <143558.rc740078023@nixpkgs.nixlore.dev>
References: <143558@nixpkgs.nixlore.dev> <143558.rc740078023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143558#discussion_r741574130
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sdl-jstest/default.nix b/pkgs/tools/misc/sdl-jstest/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "sdl-jstest";
> -  version = "2018-06-15";
> +  version = "20180114";
>  
>    # Submodules
>    src = fetchgit {
>      url = "https://github.com/Grumbel/sdl-jstest";
>      rev = "aafbdb1ed3e687583037ba55ae88b1210d6ce98b";

This should be fixed in the sense that it will not generate bad PRs like this
