From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 2.2.7 -> 3.0, unvendor libs
Date: Thu, 26 May 2022 03:02:31 +0000
Message-ID: <173370.r985673353@nixpkgs.nixlore.dev>
In-Reply-To: <173370@nixpkgs.nixlore.dev>
References: <173370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173370#pullrequestreview-985673353
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried this running as a server on `x86_64-linux` and TurboVNC 3.0 (on macOS, not from nixpkgs) as a client, along with VirtualGL 3.0, and everything worked great.

Your PR title and commit message have a Unicode character in the middle that doesn't render on my system instead of the expected ASCII `->`. Please fix these so the history doesn't get polluted.

I think it would also be nice to add `xterm` to the server path on line 117 to give the user something other than a black screen when they connect. The total addition to the closure size is 2.63MiB out of 1.43GiB. While you are at it, combine line 124 to avoid double-wrapping.
