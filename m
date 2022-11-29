From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.trustme: Fix tests on aarch64
Date: Tue, 29 Nov 2022 17:21:41 +0000
Message-ID: <203584.c1331011351@nixpkgs.nixlore.dev>
In-Reply-To: <203584@nixpkgs.nixlore.dev>
References: <203584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203584#issuecomment-1331011351
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, maybe it would be more understandable as `(! (isAarch64 && isDarwin))` but it also wouldn't be very nice to look at.
