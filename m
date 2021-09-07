From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.pkgs.pyroma: test fails with segmentation fault
Date: Tue, 07 Sep 2021 21:42:37 +0000
Message-ID: <136901.c914647919@nixpkgs.nixlore.dev>
In-Reply-To: <136901@nixpkgs.nixlore.dev>
References: <136901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136901#issuecomment-914647919
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the issue is https://nedbatchelder.com/blog/201010/surprising_getattr_recursion.html, and also https://bugs.python.org/issue41909. I opened https://github.com/regebro/pyroma/pull/66 which fixes it.
