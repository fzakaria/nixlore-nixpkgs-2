From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Wed, 13 Mar 2024 19:20:21 +0000
Message-ID: <248547.c1995469926@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1995469926
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly off-topic, but posting it here because it seems to target the same use-case.

Just encountered Flox over at https://github.com/flox/flox and https://flox.dev/.

Which has something called [`ld-floxlib`](https://github.com/flox/flox/blob/293625693b11ec74ef78520c485c2943162f9b44/pkgdb/src/ld-floxlib.c#L2) which uses LD_AUDIT to achieve similar semantics as what this PR is trying to achieve, but without patching `glibc`.
