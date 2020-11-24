From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 24 Nov 2020 14:26:09 +0000
Message-ID: <97702.c733007703@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733007703
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed about this a bit during the NixOS systemd meeting.

Merging these is non-trivial, is somewhat hard to get right, and would need even more documentation and testing.

Given we're slowly deprecating usage of tmpfiles in favor of `StateDirectory=` etc., I propose keeping the existing structure, and closing this.
