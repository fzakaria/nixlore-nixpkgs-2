From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.astropy: 5.3.3 -> 5.3.4
Date: Fri, 06 Oct 2023 11:27:14 +0000
Message-ID: <259154.c1750468038@nixpkgs.nixlore.dev>
In-Reply-To: <259154@nixpkgs.nixlore.dev>
References: <259154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259154#issuecomment-1750468038
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is green for all platforms besides aarch64-darwin, which may take too long for it to succeed. This package doesn't use special Darwin dependencies, so I don't expect it to fail on that platform. Merging.
