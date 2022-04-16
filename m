From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] qt5: inherit stdenv for modules and override gcc version for qt512 and qt514
Date: Sat, 16 Apr 2022 13:24:09 +0000
Message-ID: <168869.c1100662485@nixpkgs.nixlore.dev>
In-Reply-To: <168869@nixpkgs.nixlore.dev>
References: <168869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168869#issuecomment-1100662485
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linker errors on aarch64-linux; they used to work:

https://hydra.nixos.org/job/nixpkgs/staging-next/libsForQt514.qtbase.aarch64-linux
