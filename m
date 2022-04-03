From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CompressRawZlib: 2.101 -> 2.103
Date: Sun, 03 Apr 2022 23:44:35 +0000
Message-ID: <167080.c1086976198@nixpkgs.nixlore.dev>
In-Reply-To: <167080@nixpkgs.nixlore.dev>
References: <167080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167080#issuecomment-1086976198
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bundled zlib for this module contains a patch to deal with crc errors. Should we consider https://github.com/madler/zlib/commit/ec3df00224d4b396e2ac6586ab5d25f673caa4c2 in our `zlib` as well?

I'm not sure how we want to progreaa with staging-next, but another patch would throw us back quite a bit, so I have to wonder if that is worth it, or if we can address this with the next staging-next.
