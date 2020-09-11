From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 12:04:36 +0000
Message-ID: <97702.c691053606@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-691053606
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something along those lines is definitely an improvement :+1: I'll point out that there is still the issue that we have `systemd.tmpfiles.packages` which inserts raw text into the end result - not conducive to proper merging/overwriting.

I look forward to hearing some opinions of other people, some of whom I know who have already thought about this in more detail than I have.
