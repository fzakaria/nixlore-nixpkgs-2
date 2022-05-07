From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2: fix cross-compilation
Date: Sat, 07 May 2022 12:20:08 +0000
Message-ID: <171705.c1120200390@nixpkgs.nixlore.dev>
In-Reply-To: <171705@nixpkgs.nixlore.dev>
References: <171705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171705#issuecomment-1120200390
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be better to put wayland-scanner in `nativeBuildInputs` and simply replace `$(WAYLAND_SCANNER)` with `wayland-scanner`. Taking `buildPackages` as function argument makes it difficult to override waylang-scanner externally.
