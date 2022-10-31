From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libphonenumber: fix cross-compilation
Date: Mon, 31 Oct 2022 11:21:53 +0000
Message-ID: <192661.c1296945718@nixpkgs.nixlore.dev>
In-Reply-To: <192661@nixpkgs.nixlore.dev>
References: <192661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192661#issuecomment-1296945718
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg has trouble with the cross-compilation, could you check?

The cross-compilation worked on the x86_64-linux worker FWIW, on the other ones it failed due to a dependency (icu4c). I wouldn't block on this, it seems like an unrelated issue and the x86_64-linux pkgsCross build should be enough to cover this particular PR.

(Also, given that it's been 8 days, a rebase might just fix it magically.)

+1 re: gtest in buildInputs vs. checkInputs, if that doesn't cause the build to fail at configure time (required dep).
