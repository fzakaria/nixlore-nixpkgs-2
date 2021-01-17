From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: pkgconfig -> pkg-config
Date: Sun, 17 Jan 2021 04:08:12 +0000
Message-ID: <109595.c761728370@nixpkgs.nixlore.dev>
In-Reply-To: <109595@nixpkgs.nixlore.dev>
References: <109595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109595#issuecomment-761728370
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> honestly, I would just `s/pkgconfig/pkg-config/g` everything, then just add an `pkgconfig = pkg-config` in alias.nix

This wouldn't work because there's several instances of `pkgconfig` being used in strings, e.g. in `installPhase`.
