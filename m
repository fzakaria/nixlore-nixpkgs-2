From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adjust recent attribute deprecations
Date: Fri, 14 Oct 2022 10:10:54 +0000
Message-ID: <195702.c1278795142@nixpkgs.nixlore.dev>
In-Reply-To: <195702@nixpkgs.nixlore.dev>
References: <195702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195702#issuecomment-1278795142
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin The solution should be to fix whatever causes us to not be able to use warnings then. A proper deprecation timeline is much more important than removing a bunch of aliases that have no negative impact. So I really appreciate the effort by @piegamesde here.

In this case we should fully revert both PR's and wait with deprecations of aliases until something like RFC 127 is implemented.
