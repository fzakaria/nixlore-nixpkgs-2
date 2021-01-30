From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] firefox: 84.0.2 -> 85.0; firefox-esr: 78.6.1esr -> 78.7.0esr
Date: Sat, 30 Jan 2021 13:24:49 +0000
Message-ID: <111180.c770212207@nixpkgs.nixlore.dev>
In-Reply-To: <111180@nixpkgs.nixlore.dev>
References: <111180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111180#issuecomment-770212207
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -I nixpkgs=. -A pkgs.firefox` results in `ERROR: Rust compiler 1.44.1 is too old.`. It requires `1.47.0` or newer.
