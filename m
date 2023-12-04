From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 04 Dec 2023 16:29:17 +0000
Message-ID: <105910.c1839006326@nixpkgs.nixlore.dev>
In-Reply-To: <105910@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#issuecomment-1839006326
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added some tests. This was the first time I wrote any nixos tests and so this is just an adaptation of  [tests/nixos-rebuild-specialisations.nix](https://github.com/NixOS/nixpkgs/blob/739d72c5c2181fc202d1a64fd1d575d1bdaca722/nixos/tests/nixos-rebuild-specialisations.nix) - but I don't really know if this can be simplified any more...

@Mic92 @SuperSandro2000 What else do you think is necessary for this PR?

@SuperSandro2000 you mentioned a few things you wanted to do in https://github.com/NixOS/nixpkgs/pull/105910#pullrequestreview-973193522
