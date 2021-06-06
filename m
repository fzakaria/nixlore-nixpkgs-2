From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Sun, 06 Jun 2021 19:37:20 +0000
Message-ID: <111616.c855451052@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-855451052
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bootstrap tools you've built are already using the bootstrap-tools I added in the commit and I'm pretty sure that this makes a difference already. Apart from that I'm not sure which state exactly I used (it's not necessarily a commited state). In the end this was primarily to check whether the approach works fine.

How about building fresh bootstrap tools from the latest rev in the branch and check for their reproducibility then? Also we'd need @vcunat or @edolstra to push them to tarballs.nixos.org in the end, so at least another maintainer who can verify reproducibility.
