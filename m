From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: 1.65.0 -> 1.66.0
Date: Fri, 16 Dec 2022 00:24:04 +0000
Message-ID: <206270.c1353939573@nixpkgs.nixlore.dev>
In-Reply-To: <206270@nixpkgs.nixlore.dev>
References: <206270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206270#issuecomment-1353939573
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out building 11k packages wasn't needed to figure out the issue.

I've described the strategy for dealing with this in 70d39d1679e38e018a540de0a582f97e6a89cff7, as well as added a note that I *believe* is correct in ebce964b12f5c99d9f30b2bbe2e0f43e3c4e4713. Let me know if anything is unclear.

cc @zowoq
