From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `substituteAll` is a terrible function and we need to stop using it / fix it
Date: Tue, 01 Dec 2026 11:15:05 +0000
Message-ID: <237216.c7309380148@nixpkgs.nixlore.dev>
In-Reply-To: <237216@nixpkgs.nixlore.dev>
References: <237216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237216#issuecomment-7309380148
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Elephant in the room: This isn't [Nix substitution](https://nixos.org/manual/nix/stable/glossary#gloss-substituter), and that's really bad for what's supposed to be a coherent ecosystem. I think we should change Nixpkgs `substitute` to `replace` whenever we have the opportunity.

Not the reason I was doing this (although I do agree it is confusing), but: https://github.com/NixOS/nixpkgs/pull/595702 / https://github.com/NixOS/nixpkgs/pull/595864 / https://github.com/NixOS/nixpkgs/pull/595872 (and https://github.com/NixOS/nixpkgs/pull/593818 for the remainder).
