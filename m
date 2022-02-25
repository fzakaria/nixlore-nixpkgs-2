From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.4.0 -> 5.4.1
Date: Fri, 25 Feb 2022 01:33:36 +0000
Message-ID: <161743.c1050429169@nixpkgs.nixlore.dev>
In-Reply-To: <161743@nixpkgs.nixlore.dev>
References: <161743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161743#issuecomment-1050429169
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great.

Should I send a PR to remove the `sed`-based substitution to partially apply https://github.com/xrootd/xrootd/pull/1619, which is now included in the release.
https://github.com/NixOS/nixpkgs/pull/161743/files#diff-d06705002beb4906e0665665a63585ed1383184d34cfe657e7532390acfd8eb3R62-R66
