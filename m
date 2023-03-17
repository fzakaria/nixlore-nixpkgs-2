From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Fri, 17 Mar 2023 19:34:43 +0000
Message-ID: <221419.c1474314809@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1474314809
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to explore ld's `--no-insert-timestamp` and `strip`'s `--enable-deterministic-archives`.
