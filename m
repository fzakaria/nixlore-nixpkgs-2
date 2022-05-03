From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.boot.biosUsb.x86_64-linux fails on hydra: "cpage out of range (5)"
Date: Tue, 03 May 2022 07:51:03 +0000
Message-ID: <170803.c1115826156@nixpkgs.nixlore.dev>
In-Reply-To: <170803@nixpkgs.nixlore.dev>
References: <170803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170803#issuecomment-1115826156
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you be able to bisect between b3fa8577 and 1.13.0?

I could, though it's rather slow work, since the problem doesn't occur every time. Also it's not entirely clear it would help much: I noticed that when I add some debugging statements to seabios in just the right/wrong places, I can no longer reproduce the problem either... so even if we find the first commit that reproduces the problem, that might not be the commit that actually introduced the bug.
