From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox: use desktopItems machinery; munt: 2.5.0 -> 2.5.3
Date: Tue, 01 Feb 2022 13:55:21 +0000
Message-ID: <157633.c1026868906@nixpkgs.nixlore.dev>
In-Reply-To: <157633@nixpkgs.nixlore.dev>
References: <157633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157633#issuecomment-1026868906
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think libmt32emu corresponds to the entirety of "Munt", that's why I made it use the `munt_*` tags instead.

munt is a monorepo, and the tarballs capture everything of it, not being separated.

> We could look into splitting up every subproject into its own subpackage since all of them use a different version number & have their own releases, but I think this bump is not correct as-is?

For the current purposes, the bump looks OK. Maybe in the future they will use some unified versioning. 
This commit points on such a direction:

https://github.com/munt/munt/commit/8731689ccc9877df365b502d4f512ccf9d79d9f3

Indeed, comparing them with master:

https://github.com/munt/munt/compare/munt_2_5_0..master
https://github.com/munt/munt/compare/libmt32emu_2_5_3..master
