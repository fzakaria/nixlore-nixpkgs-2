From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 01:42:38 +0000
Message-ID: <256884.rc1335303480@nixpkgs.nixlore.dev>
In-Reply-To: <256884.r1641201861@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev> <256884.r1641201861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#discussion_r1335303480
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/justbuild/default.nix b/pkgs/development/tools/build-managers/justbuild/default.nix
> @@ -0,0 +1,148 @@
> [...]
> +    mkdir -p $out/bin
> +
> +
> +    install -m 755 -Dt "$out/bin" "../build/out/bin/just"
> +    install -m 755 -Dt "$out/bin" "../build/out/bin/just-mr"
> +    install -m 755 -DT "bin/just-import-git.py" "$out/bin/just-import-git"
> +
> +    mkdir -p $out/share/bash-completion/completions

Nit: You're quoting `$out` in some places, but not others such as here
