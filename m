From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Sun, 14 Mar 2021 17:15:54 +0000
Message-ID: <115011.rc593932386@nixpkgs.nixlore.dev>
In-Reply-To: <115011.rc593917048@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.rc593917048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r593932386
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -25,16 +25,11 @@ crystal.buildCrystalPackage rec {
>    lockFile = ./shard.lock;
>  
>    installPhase = ''

> @loewenheim It is important to copy the whole `bin` and `share` directories to `$out`, as `kcr` will look in `share`.

Do the various scripts in `share` still need to be linked into `bin`?
