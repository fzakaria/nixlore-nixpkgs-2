From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: make rust jemalloc-sys use nixpkgs jemalloc build
Date: Thu, 02 Nov 2023 16:40:46 +0000
Message-ID: <243324.c1791091439@nixpkgs.nixlore.dev>
In-Reply-To: <243324@nixpkgs.nixlore.dev>
References: <243324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243324#issuecomment-1791091439
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, yes.  We have two options, then.  Make every package only conditionally depend on rust-jemalloc-sys when !stdenv.hostPlatform.isStatic, or set rust-jemalloc-sys to null in that case.  @yu-re-ka, any thoughts?
