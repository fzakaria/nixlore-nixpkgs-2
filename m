From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_rocm:_5.2.3_=E2=86=92_5.3.0?=
Date: Thu, 13 Oct 2022 21:42:08 +0000
Message-ID: <195403.c1278208463@nixpkgs.nixlore.dev>
In-Reply-To: <195403@nixpkgs.nixlore.dev>
References: <195403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195403#issuecomment-1278208463
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing and for merging it!

I know, it would be really nice to reduce the patches again, I hope I find some time to do that. The rocm-comgr patch is already upstream, it just didn’t make it into this release.
There were quite a few cmake changes this release. In general, the build system moved into the right direction of being more generic, it just doesn’t handle the nix qirks well (e.g. doesn’t expect the `CMAKE_INSTALL_LIBDIR` and others to be an absolute path).
