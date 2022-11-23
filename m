From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] staging-next-22.05 - iteration 15 - 2022-11-20
Date: Wed, 23 Nov 2022 07:28:40 +0000
Message-ID: <202023.c1324651374@nixpkgs.nixlore.dev>
In-Reply-To: <202023@nixpkgs.nixlore.dev>
References: <202023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202023#issuecomment-1324651374
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No regressions have appeared on Hydra.  There are 33k `*-darwin` jobs not finished yet, but that's not a regression, as the current `release-22.05` has even fewer binaries for those (the previous `staging-next-22.05` iteration skipped them).  So they'll just catch up over time either way, no use delaying `*-linux` because of them.
