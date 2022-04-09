From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmoji has started taking forever to build.
Date: Sat, 09 Apr 2022 21:17:28 +0000
Message-ID: <167869.c1094125678@nixpkgs.nixlore.dev>
In-Reply-To: <167869@nixpkgs.nixlore.dev>
References: <167869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167869#issuecomment-1094125678
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after a brief look at this
fontforge has a reported regression in its ability to remove overlaps (https://github.com/fontforge/fontforge/issues/4859)
but if openmoji is the only font that is failing because of that, maybe they're relying too much on fontforge's abliity to fix things at build time

(with the latest master commits from openmoji and fontforge, the openmoji build also hangs)
