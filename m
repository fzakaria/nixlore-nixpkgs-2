From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom (text editor) crashes when attempting to use the open-file dialogue
Date: Wed, 22 Jul 2020 03:49:57 +0000
Message-ID: <93605.c662225547@nixpkgs.nixlore.dev>
In-Reply-To: <93605@nixpkgs.nixlore.dev>
References: <93605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93605#issuecomment-662225547
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark Hmm, my first guess would have been because it doesn't follow the proper stdenv phases https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/atom/default.nix#L44
