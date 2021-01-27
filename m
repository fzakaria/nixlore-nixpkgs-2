From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 15:51:28 +0000
Message-ID: <110930.c768380552@nixpkgs.nixlore.dev>
In-Reply-To: <110930@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#issuecomment-768380552
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A substituteInPlace with an unmatched pattern got detected:

@SuperSandro2000 That is very useful, how does that work?

> `pattern '/sbin' doesn't match anything`

Something in nixpkgs seems to move `sbin/` contents to bin.

Should we replace the use of `sbin` generally in `installPhase`?
