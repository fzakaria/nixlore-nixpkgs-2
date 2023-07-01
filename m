From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 17:31:24 +0000
Message-ID: <239636.rc1248905721@nixpkgs.nixlore.dev>
In-Reply-To: <239636.rc1248903109@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.rc1248903109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248905721
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-aux/pandoc-filters/link-manpages.nix b/doc/build-aux/pandoc-filters/link-manpages.nix

Yeah, nixos-search uses this file. I guess it should be moved into the nixos-search tree before we remove it here
