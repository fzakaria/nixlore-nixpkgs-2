From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 4.2.0 -> 4.2.0-12
Date: Sat, 19 Aug 2023 21:26:06 +0000
Message-ID: <247182.r1585759716@nixpkgs.nixlore.dev>
In-Reply-To: <247182@nixpkgs.nixlore.dev>
References: <247182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247182#pullrequestreview-1585759716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, why are we downloading all these patches instead of simply downloading the patched tarball?

If upstream doesn't post tarballs for these micro-releases then maybe either (a) they aren't important enough for us to track them (i.e. just wait for 4.2.1) or (b) we should use `fetchGit` instead of trying to fool around with patching tarballs.
