From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk 17
Date: Sun, 26 Sep 2021 09:44:16 +0000
Message-ID: <137956.c927271770@nixpkgs.nixlore.dev>
In-Reply-To: <137956@nixpkgs.nixlore.dev>
References: <137956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137956#issuecomment-927271770
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To start off, this builds and works fine https://github.com/Uthar/nixpkgs/commit/f9bd12e59cccdbfac95096ca61697252c07e017b, some notes:
- Can't run tests because jtreg isn't packaged (https://github.com/asbachb/nixpkgs/tree/jtreg
- Can't build docs because it fails with `error: unknown tag: textarea`
- Haven't built the case with no adoptopenjdk as bootstrap, but the derivation itself compiles just fine with the `if` removed.
- Worked around bizarre error in `LegalNoticeFilePlugin` by patching out the failing check
