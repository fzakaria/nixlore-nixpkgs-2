From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grub: error: symbol grub_calloc not found (after upgrade to 21.05)
Date: Mon, 05 Jul 2021 09:46:02 +0000
Message-ID: <127925.c873971293@nixpkgs.nixlore.dev>
In-Reply-To: <127925@nixpkgs.nixlore.dev>
References: <127925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127925#issuecomment-873971293
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb thanks, that might play a role indeed, I remember on the first install (fedora a long time ago) the selection of the boot device was a bit involved due to the (unused) RAID functionality (it's a HP microserver gen8) and the desire to boot from a non-data drive (i.e. not connected to the backplane).

Would you know of a good way how/where to find potentially polluting old `grub` remnants and how to get rid of them?
