From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.38.1 -> 2.39.0
Date: Mon, 12 Dec 2022 14:00:58 +0000
Message-ID: <205682.c1346561070@nixpkgs.nixlore.dev>
In-Reply-To: <205682@nixpkgs.nixlore.dev>
References: <205682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205682#issuecomment-1346561070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does git trigger this many rebuilds? Shouldn't it mostly be used in FODs?

mainly because build functions use it like buildRustPackage https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/build-rust-package/default.nix#L120
