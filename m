From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 04:49:51 +0000
Message-ID: <97702.c690871542@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-690871542
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do I use as an attribute name when I want to do both "d /tmp ..." and "Z /tmp ..."? If I can't use the path as the attribute name then there isn't any sane merging and you're no further ahead than you were with a list.

Good point, never used it with 2 times the same path.
What about using the submodule or list of the submodule? Then we only have a list of we need the path more then once.
