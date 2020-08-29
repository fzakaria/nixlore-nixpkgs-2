From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustscan: set platform to platforms.all #1234
Date: Sat, 29 Aug 2020 23:33:39 +0000
Message-ID: <96644.c683353075@nixpkgs.nixlore.dev>
In-Reply-To: <96644@nixpkgs.nixlore.dev>
References: <96644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96644#issuecomment-683353075
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed as `buildRustPackage` sets `meta.platforms`.

https://github.com/NixOS/nixpkgs/blob/5cfd8275a64da9fd38d061441dbce74ccb5c1ddd/pkgs/build-support/rust/default.nix#L244-L247
