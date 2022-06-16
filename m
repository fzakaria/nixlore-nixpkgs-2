From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Thu, 16 Jun 2022 12:08:17 +0000
Message-ID: <163489.c1157585531@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1157585531
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also broke `pkgsStatic.libunwind`. :(  I think we've discovered the reason the shared libraries were built unconditionally in the first place.
