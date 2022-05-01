From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-04-23
Date: Sun, 01 May 2022 06:14:17 +0000
Message-ID: <169965.c1114144944@nixpkgs.nixlore.dev>
In-Reply-To: <169965@nixpkgs.nixlore.dev>
References: <169965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169965#issuecomment-1114144944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  Actually, for the stuff built on Hydra as part of _this_ iteration, also the systemd rebuild is missing (77a189e066a839).

It was merged much later than expected, so I deferred it to the next one.  As I didn't want to juggle reverts, I pointed Hydra to a new branch before that merge (`staging-next-2022-04-23`).  I thought it would be very fast, but unfortunately Hydra's speed for aarch64-linux is a fraction of the usual, and moreover the whole farm was out for a day or two.
