From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Iosevka: missing webfonts
Date: Tue, 01 Nov 2022 13:12:16 +0000
Message-ID: <182465.c1298489831@nixpkgs.nixlore.dev>
In-Reply-To: <182465@nixpkgs.nixlore.dev>
References: <182465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182465#issuecomment-1298489831
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this might be a good use case for split-output derivations? Leave traditional fonts in `out` and put web fonts in a separate `woff2` output?

EDIT: apparently the place for such a discussion would be https://github.com/NixOS/nixpkgs/pull/91518, which seems dead
