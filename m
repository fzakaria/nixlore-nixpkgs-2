From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 11 Feb 2021 10:12:41 +0000
Message-ID: <105026.c777335658@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-777335658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if someone's changed this but right now it has the same amount of shares configured as `jobset/nixpkgs/trunk`.  Still, NixOS releases have orders of magnitude more.  I expect it wouldn't hurt to get even higher, given that the builds get scheduled on a non-overlapping set of machines &ndash; but I'd expect that even now it should be OK, only lagging a little when empty `aarch64-darwin` queue gets filled.
