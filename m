From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: support content mode and ownership
Date: Thu, 03 Dec 2020 17:23:31 +0000
Message-ID: <104292.r544193355@nixpkgs.nixlore.dev>
In-Reply-To: <104292@nixpkgs.nixlore.dev>
References: <104292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104292#pullrequestreview-544193355
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks like I can't directly comment on a non-modified line, but this probably deserves documentation, at least around the `contents ? []` line, and maybe at other places if we already have documentation about make-disk-image.

Also, do you know of an easy way to test this PR, ideally something directly nix-buildable like a NixOS test?
