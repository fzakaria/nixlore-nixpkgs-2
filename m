From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils no longer cross-compiles (target: aarch64-linux, buildHost: x86_64-linux)
Date: Fri, 08 Apr 2022 10:49:31 +0000
Message-ID: <167831.c1092732971@nixpkgs.nixlore.dev>
In-Reply-To: <167831@nixpkgs.nixlore.dev>
References: <167831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167831#issuecomment-1092732971
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, probably fixed in that pr 🙂. Issue is that it wasn't producing shared libraries without that pr, so the zlib derivation was kinda empty
