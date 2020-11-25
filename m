From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluespec unstable-2020.02.09 -> unstable-2020.11.04
Date: Wed, 25 Nov 2020 16:10:05 +0000
Message-ID: <103730.c733801972@nixpkgs.nixlore.dev>
In-Reply-To: <103730@nixpkgs.nixlore.dev>
References: <103730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103730#issuecomment-733801972
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming I've pushed this commit, along with a fix for an incorrect `sha256` hash, as part of d402d913d754469f421572284e00292f83de1af5 (with credit to you, of course.) I suspect the hash thing happened because source attributes are fixed-output, so if you download the source once you can screw up the hash later and it'll still succeed, unfortunately.

I've tested this package on my Ryzen machine however and it seems to build just fine. Let's keep submitting any improvements incrementally, either to upstream or here! Thanks for your help.
