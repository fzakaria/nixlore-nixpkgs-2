From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Sat, 04 Dec 2021 10:01:19 +0000
Message-ID: <147818.c986002021@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-986002021
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch is not referenced from `pkgs/development/tools/build-managers/cmake/default.nix`

I think it's used in `pkgs/development/tools/build-managers/cmake/default.nix:  ++ lib.optional (stdenv.isDarwin && isBootstrap) ./remove-systemconfiguration-dep.patch`
