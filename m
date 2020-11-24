From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 24 Nov 2020 18:56:41 +0000
Message-ID: <97702.c733170771@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733170771
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can just drop the `d` line from your own config, which is the duplicate that `systemd-tmpfiles` complains about.

I can't because I want different permissions there - `2770` instead of `-`.

> Maybe I should open a PR to replace the usage of `tmpfiles` in `mpd` thinking

And what would you do?
