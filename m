From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Fri, 21 Jan 2022 18:09:28 +0000
Message-ID: <155669.c1018744166@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1018744166
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/doc/manual/development/option-declarations.section.md` is probably a good place to put docs for this. if you're up to `mkEnableOption` would fit in there too :) the xml files are generated from md with `md-to-db.sh`, and from there you can build the manual as usual.

nixpkgs does not currently recommend any formatter (or even format). as long as new code roughly matches what surrounds it things are pretty much fine.
