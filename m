From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Fri, 10 Feb 2023 10:39:46 +0000
Message-ID: <213324.c1425604625@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1425604625
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are over 20 packages that depend directly on python3Packages.dask, I guess the change is still too specific and doesn't help to unbreak other packages (that I don't maintain).

Let's check how many of those are not optional first.
That said, I wouldn't want to introduce an abstraction just for those 20, let's rather be explicit and remove the `dask` dependency where it isn't needed. Until `aarch64-linux` works again, of course.
