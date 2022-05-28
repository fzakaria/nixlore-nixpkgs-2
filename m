From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.watchdog: fix darwin-x86_64 build
Date: Sat, 28 May 2022 16:13:26 +0000
Message-ID: <171388.c1140290908@nixpkgs.nixlore.dev>
In-Reply-To: <171388@nixpkgs.nixlore.dev>
References: <171388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171388#issuecomment-1140290908
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be unrelated, but I was unable to [get the tests to pass](https://github.com/NixOS/nixpkgs/issues/175032) on this package with darwin-aarch64 unless I explicitly disabled the fsevents test (among other things).
