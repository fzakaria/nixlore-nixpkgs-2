From: "ylh" <ylh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: add DarwinTools to buildInputs on darwin
Date: Wed, 01 Dec 2021 03:38:50 +0000
Message-ID: <148087.c983255563@nixpkgs.nixlore.dev>
In-Reply-To: <148087@nixpkgs.nixlore.dev>
References: <148087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148087#issuecomment-983255563
X-GitHub-Login: ylh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In what way? The `x86_64-darwin` stdenv is still on 10.12 and `src/cmd/devdraw/mac-screen.m` still calls APIs introduced in 10.13. The current value for `meta.broken` remains accurate.
