From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.21.0 -> 0.21.1
Date: Sat, 23 Apr 2022 16:06:03 +0000
Message-ID: <169934.c1107526987@nixpkgs.nixlore.dev>
In-Reply-To: <169934@nixpkgs.nixlore.dev>
References: <169934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169934#issuecomment-1107526987
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, this new version has 100 tests failing out of 1100. 
I'm not too happy about it, but I have to say that the tests were already failing on darwin for a long time.

on darwin the kafka failure was a weird symbol missing. It made me think it was a matter of the sdk used in nix being too old.
Removing the kafka feature another thing broke (If I remember correctly it was during zstd-sys build. Since the failure was not immediately obvious, I just gave up).

no rush on this. If you ever have time, great, however there might be more important stuff.
I'm there if you need.
