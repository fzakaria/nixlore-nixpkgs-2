From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.aarch64-multiplatform.containerd: fails with Exec format error
Date: Tue, 19 Apr 2022 18:23:24 +0000
Message-ID: <131964.c1102953184@nixpkgs.nixlore.dev>
In-Reply-To: <131964@nixpkgs.nixlore.dev>
References: <131964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131964#issuecomment-1102953184
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try to build containerd and the build is now working, but it has /lib/ld-linux-aarch64.so.1 set as interpreter. So that's still not right.

Naively adding GOARM (copying from buildGoPackage) to the buildGoModule script doesn't work.
