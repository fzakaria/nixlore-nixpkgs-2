From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-embed: 0.8.0 -> 0.10.1
Date: Tue, 11 May 2021 16:59:37 +0000
Message-ID: <122513.c838830934@nixpkgs.nixlore.dev>
In-Reply-To: <122513@nixpkgs.nixlore.dev>
References: <122513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122513#issuecomment-838830934
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 0.10.1.

Switch from fetchFromGithub to fetchCrate because upstream didn't tag the 0.10.1 release on github (but did release a crate on crates.io).

Compiles with the ftdi feature by default.
