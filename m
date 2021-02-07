From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: makeWrapper buildInputs to nativeBuildInputs, makeWrapper: use proper shell when cross-compiling
Date: Sun, 07 Feb 2021 12:01:44 +0000
Message-ID: <112276.c774662846@nixpkgs.nixlore.dev>
In-Reply-To: <112276@nixpkgs.nixlore.dev>
References: <112276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112276#issuecomment-774662846
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It did not get fixed and this PR breaks cross-compilation for all these packages :D. The offending code is at https://github.com/nixos/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L513..L514
