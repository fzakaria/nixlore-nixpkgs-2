From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 190 -> 192
Date: Mon, 15 Nov 2021 19:14:58 +0000
Message-ID: <146167.c969233716@nixpkgs.nixlore.dev>
In-Reply-To: <146167@nixpkgs.nixlore.dev>
References: <146167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146167#issuecomment-969233716
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test `test_symlink_root` needs to be added to the exclusions for Darwin (and an issue probably raised with upstream) but otherwise this builds and works on `x86_64-darwin` fine.

For future reference, the relevant part of the expected output is ` crw-r--r-- root/root             1,  3 2015-06-24 14:47 /null` but Darwin outputs ` crw-r--r-- root/wheel            1,  3 2015-06-24 09:47 /null`.
