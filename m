From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.63.1 -> 0.64.1
Date: Fri, 02 Dec 2022 17:48:14 +0000
Message-ID: <200240.c1335587925@nixpkgs.nixlore.dev>
In-Reply-To: <200240@nixpkgs.nixlore.dev>
References: <200240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200240#issuecomment-1335587925
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may drop a few line from the cross-files too: [mesonbuild/meson@8a8ab9a](https://github.com/mesonbuild/meson/commit/8a8ab9a8e0c2cefb6faa0734e52803c74790576c)

Our cross-file doesn't seem to include references to these binaries:

https://github.com/NixOS/nixpkgs/blob/4b6303bf3d6f3ee2d2a20a8ba69678e3fc5e0f6f/pkgs/stdenv/generic/make-derivation.nix#L385-L399
