From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 05:08:22 +0000
Message-ID: <127863.c867339411@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867339411
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am not wrong yet, `qmk` CLI can do everything except compilation.

Now comes the most confusing part: how to deal with the cross compilers.

[As I have said before](https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-865149209), QMK is a tool to be used in a `shell.nix`-like environment. I think we can provide a `shell.nix` file describing a complete environment for QMK hacking. It is way cleaner than installing the cross compilers as a dependency of qmk cli.
