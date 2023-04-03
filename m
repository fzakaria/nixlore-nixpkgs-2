From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Refactor GHC expressions
Date: Mon, 03 Apr 2023 11:25:07 +0000
Message-ID: <123599.c1494146729@nixpkgs.nixlore.dev>
In-Reply-To: <123599@nixpkgs.nixlore.dev>
References: <123599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123599#issuecomment-1494146729
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing, since we have a common expression for all hadrian GHCs now. I think refactoring the old ones is likely just busywork that wouldn't yield any improvements at this point. Making changes to multiple of the make GHCs at the same time works tolerably well with `patch(1)`.
