From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Sat, 20 Mar 2021 13:00:09 +0000
Message-ID: <114031.c803314903@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#issuecomment-803314903
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the build error by adding the following patch to the spidermonkey_78_6 derivation: https://github.com/chvp/nixpkgs/blob/a1a03554af1186669a645609e25a9476f267280b/pkgs/games/0ad/spidermonkey-cargo-toml.patch
