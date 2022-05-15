From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: 2.3.6 -> 2.3.8
Date: Sun, 15 May 2022 20:09:06 +0000
Message-ID: <155184.rc873219840@nixpkgs.nixlore.dev>
In-Reply-To: <155184.rc869166387@nixpkgs.nixlore.dev>
References: <155184@nixpkgs.nixlore.dev> <155184.rc869166387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155184#discussion_r873219840
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/koka/default.nix b/pkgs/development/compilers/koka/default.nix
> @@ -40,7 +46,8 @@ mkDerivation rec {
>    postInstall = ''
>      mkdir -p $out/share/koka/v${version}
>      cp -a lib $out/share/koka/v${version}
> -    cp -a kklib $out/share/koka/v${version}
> +    # cp -a kklib $out/share/koka/v${version}

I removed this commented-out line
