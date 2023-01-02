From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Mon, 02 Jan 2023 12:57:24 +0000
Message-ID: <208013.r1233752923@nixpkgs.nixlore.dev>
In-Reply-To: <208013@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#pullrequestreview-1233752923
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I approve this definitely for x86_64-linux, and for aarch64-linux I trust your tests. However, I cannot test it for aarch64-linux, since master and this PR's branch fail for me for `pkgsCross.aarch64-multiplatform.opencolorio` on x86_64-linux. At the same time, Hydra seems to be fine with aarch64-linux on master. So it seems to be a problem on my side, not sure what that is.

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
