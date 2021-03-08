From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: 6.1.2 -> 6.2.2
Date: Mon, 08 Mar 2021 17:52:00 +0000
Message-ID: <113382.c792948504@nixpkgs.nixlore.dev>
In-Reply-To: <113382@nixpkgs.nixlore.dev>
References: <113382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113382#issuecomment-792948504
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the future, please do not merge any pytest major or minor updates without exhaustive testing of the package set. Updates of this package always result in some breakage, and in this case it resulted in aiohttp failing. Updating Python packages (like these) is difficult because of the regressions they introduce, and is why these are typically done together.
