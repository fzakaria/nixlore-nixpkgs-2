From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.3.5 -> 21.3.6
Date: Mon, 21 Feb 2022 07:25:18 +0000
Message-ID: <160494.c1046549468@nixpkgs.nixlore.dev>
In-Reply-To: <160494@nixpkgs.nixlore.dev>
References: <160494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160494#issuecomment-1046549468
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: I simply retargeted it, as I expect it's to be merged very soon &ndash; before the next cycle starts. (the bump looks ready to me, though I haven't tested it)

Longer explanation:
- merges `master -> staging-next -> staging` happen automatically ever 6 hours (if conflict-less)
- the rest is manual
- actually we have a nice diagram in the manual: https://nixos.org/manual/nixpkgs/unstable/#idm140737315051616
