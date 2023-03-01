From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 01 Mar 2023 20:50:34 +0000
Message-ID: <218870.c1450826117@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1450826117
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] I have used conventional prefixes in commits
- [X] I have split the patch in to smaller commits
- [X] I have Rewritten documentation
- [X] I have changed v1.4 -> 1.4 in alexandria examples
- [X] I have removed occurences of fetchTarball
- [X] I have made it so packages.sqlite is removed before import
- [X] I have fixed the weird alexantdria.overrideLispAttrs example
- [X] I have Moved back ecl.pkg -> ecl in some places
- [X] I have Removed the unnecessary gitignore
- [X] I have removed extraneous setup-hook.nix
- [X] I have documented that the previous approach didn't trust the upstream QL data
- [X] I have switched to :nix-cl-user instead of :cl-user in builder
