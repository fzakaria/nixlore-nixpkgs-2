From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 18 Mar 2023 12:12:19 +0000
Message-ID: <221229.rc1141008382@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1140979736@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1140979736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1141008382
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,265 @@
> [...]
> +    black
> +    mypy-protobuf
> +  ]);
> +
> +  # anki shells out to git to check its revision, and also to update submodules
> +  # We don't actually need the submodules, so we stub that out
> +  fakeGit = writeShellScriptBin "git" ''
> +    #!${bash}/bin/bash

done, thanks!
