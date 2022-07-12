From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: 0.61.2 -> 0.63.0
Date: Tue, 12 Jul 2022 12:49:08 +0000
Message-ID: <181132.c1181720453@nixpkgs.nixlore.dev>
In-Reply-To: <181132@nixpkgs.nixlore.dev>
References: <181132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181132#issuecomment-1181720453
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And probably reconsider our default of "plain", because I don't think it's a good idea to be building all our packages that use Meson with `-O0` by default.

Huh? Should not `-O2` be on, when we have hardening enabled by default?

https://github.com/NixOS/nixpkgs/blob/3567e122f4d5bd1f2ef157e76e827077e037f78b/pkgs/stdenv/generic/make-derivation.nix#L173-L187
https://github.com/NixOS/nixpkgs/blob/3567e122f4d5bd1f2ef157e76e827077e037f78b/pkgs/build-support/cc-wrapper/add-hardening.sh#L41
