From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 12:50:52 +0000
Message-ID: <97702.c691075698@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-691075698
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'll point out that there is still the issue that we have `systemd.tmpfiles.packages` which inserts raw text into the end result - not conducive to proper merging/overwriting.

What if during activation, we'd read the packages' tmpfiles rules and use `jq` to merge our rules to the packages'?
