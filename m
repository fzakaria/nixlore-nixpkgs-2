From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: skip dynamic linker for static binaries
Date: Fri, 25 Dec 2020 21:26:14 +0000
Message-ID: <107596.c751292264@nixpkgs.nixlore.dev>
In-Reply-To: <107596@nixpkgs.nixlore.dev>
References: <107596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107596#issuecomment-751292264
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ could you build `nix-build -A tests.cc-wrapper -A tests.cc-wrapper-clang` on macos from this commit?
