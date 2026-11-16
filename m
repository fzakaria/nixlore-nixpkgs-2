From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.getLicenseFromSpdxIdOr: init
Date: Mon, 16 Nov 2026 23:17:11 +0000
Message-ID: <149990.c6932300767@nixpkgs.nixlore.dev>
In-Reply-To: <149990@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990#issuecomment-6932300767
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this function `getLicenseFromSpdxIdOr`, `licensesSpdx` from #333953 and `getLicenseFromSpdxId` from #141856 would be much more discoverable, if they are in `lib.licenses` (`lib/licenses/helpers.nix`) instead of `lib.meta`.  For example, it is reasonable for people looking for license-related functions to type `lib.licenses. TAB` in the nix repl.

It would also be good to mention these functions in a license section in `doc/stdenv/meta.chapter.md`.
