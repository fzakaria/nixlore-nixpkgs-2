From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport staging-22.11]: zfs: 2.1.6 -> 2.1.7
Date: Tue, 06 Dec 2022 08:42:41 +0000
Message-ID: <204659.c1338972191@nixpkgs.nixlore.dev>
In-Reply-To: <204659@nixpkgs.nixlore.dev>
References: <204659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204659#issuecomment-1338972191
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @ElvishJerricco! The part about this PR that I was most unsure about was whether I had to target `staging-22.11` or `release-22.11`. My understanding of the documentation is that staging is meant for larger changes that can cause more packages to be rebuilt.

I have rebased on `release-22.11` and I have retargeted the PR.
