From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] folly: 2019.11.11.00 -> 2020.09.28.00, fix build
Date: Tue, 13 Oct 2020 17:03:32 +0000
Message-ID: <99133.c707881991@nixpkgs.nixlore.dev>
In-Reply-To: <99133@nixpkgs.nixlore.dev>
References: <99133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99133#issuecomment-707881991
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering #59846 exists, my guess is that the build has always been failing for macOS, and is non-trivial to fix, so I don't think that should be a blocker for this being merged (should `meta.platforms` be made to exclude Darwin?).

Edit: Actually, as mentioned at the bottom of that PR, #62330 apparently fixed the macOS build. So it's not clear to me whether 2019.11.11.00 builds or not, would be useful if someone could find out.

I am pretty sure that shared libs should be built though, so I think that ought to be changed.
