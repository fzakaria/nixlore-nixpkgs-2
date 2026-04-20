From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Mon, 20 Apr 2026 20:01:30 +0000
Message-ID: <221419.c4283891866@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-4283891866
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up! Indeed it was fixed around `2.41`/`2.42`. Closed upstream report as https://sourceware.org/PR30245#c3.

In `nixpkgs` it was probably fixed in `24.11` as https://github.com/NixOS/nixpkgs/pull/304035 or as https://github.com/NixOS/nixpkgs/pull/283732.
