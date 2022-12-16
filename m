From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Fix kmod/modprobe path
Date: Fri, 16 Dec 2022 13:21:54 +0000
Message-ID: <206259.c1354759479@nixpkgs.nixlore.dev>
In-Reply-To: <206259@nixpkgs.nixlore.dev>
References: <206259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206259#issuecomment-1354759479
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I opened a PR to upgrade ceph to version 17.2.5. #206396

I tried to build your version but you made a typo in the version value (17.5.2 instead of 17.2.5) so nix can't even load the source code. I suggest to leave in your PR only the changes concerning kmod
