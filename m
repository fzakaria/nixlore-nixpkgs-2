From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-perl and nix-serve fails to build
Date: Tue, 08 Feb 2022 10:15:27 +0000
Message-ID: <158579.c1032438799@nixpkgs.nixlore.dev>
In-Reply-To: <158579@nixpkgs.nixlore.dev>
References: <158579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158579#issuecomment-1032438799
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a mismatch between nix and nix-perl. It's building nix-perl 2.3 against nix 2.6, which doesn't work.
