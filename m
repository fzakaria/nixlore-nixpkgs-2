From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 6.0 -> 6.1
Date: Sun, 18 Dec 2022 15:31:09 +0000
Message-ID: <206699.c1356822529@nixpkgs.nixlore.dev>
In-Reply-To: <206699@nixpkgs.nixlore.dev>
References: <206699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206699#issuecomment-1356822529
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this could go straight to `master` instead of `staging`, though?

Oh, good point! I somehow assumed `strace` is a frequent test dependency similar to `valgrind`. But apparently it's not! Rebased against `master`.
