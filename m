From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation.nix: Support `inputDerivation` on `disallowedReferences`
Date: Mon, 13 Feb 2023 10:52:52 +0000
Message-ID: <215168.c1427729392@nixpkgs.nixlore.dev>
In-Reply-To: <215168@nixpkgs.nixlore.dev>
References: <215168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215168#issuecomment-1427729392
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me neither. It's undocumented, so we could make it do anything that makes sense for the name. Instead of duplicating `mkShell`, we might give it its own niche, to reify the dependencies of a derivation, rather than to offer a shell environment.
This is more of a discussion for #215173 though.

 - #215173
