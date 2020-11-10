From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.audiofile failes to compile
Date: Tue, 10 Nov 2020 03:40:44 +0000
Message-ID: <103215.c724429854@nixpkgs.nixlore.dev>
In-Reply-To: <103215@nixpkgs.nixlore.dev>
References: <103215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103215#issuecomment-724429854
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yikes, `libaudiofile/libaudiofile.la` has `dependency_libs=' /nix/store/bmsy7ppz0pmcv7xc49cq4x17yvfb0wqn-x86_64-unknown-linux-musl-stage-final-gcc-debug-9.3.0-lib/x86_64-unknown-linux-musl/lib/libstdc++.la'`, no wonder things are trying to link against libstdc++.so
