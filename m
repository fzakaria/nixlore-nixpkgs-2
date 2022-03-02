From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages: bump default 5.10 -> 5.15
Date: Wed, 02 Mar 2022 09:28:27 +0000
Message-ID: <158919.c1056669944@nixpkgs.nixlore.dev>
In-Reply-To: <158919@nixpkgs.nixlore.dev>
References: <158919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158919#issuecomment-1056669944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From long-term perspective, I'd find it confusing to keep the test in -small jobsets even if it does not block the corresponding channels. (And I confirm it does not block them.)  Example: https://hydra.nixos.org/jobset/nixos/unstable-small
