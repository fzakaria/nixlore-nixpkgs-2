From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --flake <remote-flake-url> doesn't seem to work
Date: Sun, 27 Mar 2022 05:28:59 +0000
Message-ID: <165828.c1079843727@nixpkgs.nixlore.dev>
In-Reply-To: <165828@nixpkgs.nixlore.dev>
References: <165828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165828#issuecomment-1079843727
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From skimming the source it looks like this is more to do with the inferred host attribute. I think you try with `...#themachine` explicitly that it will work.
