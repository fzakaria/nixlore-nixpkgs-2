From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: fix cross-compiling extension modules
Date: Mon, 28 Dec 2020 13:22:15 +0000
Message-ID: <98915.c751710738@nixpkgs.nixlore.dev>
In-Reply-To: <98915@nixpkgs.nixlore.dev>
References: <98915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98915#issuecomment-751710738
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I successfully built all of `python3{6,7,8,9}.tests` and confirmed this still fixes `pkgsCross.raspberryPi.libselinux`, so it doesn't look like there's any conflicts due to other changes in staging in the meantime. Let's get this in :-)
