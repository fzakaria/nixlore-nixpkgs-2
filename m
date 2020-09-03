From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Thu, 03 Sep 2020 21:33:25 +0000
Message-ID: <97045.c686775815@nixpkgs.nixlore.dev>
In-Reply-To: <97045@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#issuecomment-686775815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While reading the build system sources, I noticed it also uses vendored Jasper. We might want to use the [Fedora patch](https://src.fedoraproject.org/rpms/netpbm/blob/master/f/netpbm-jasper.patch) to unbundle it or better find a way to disable it since Jasper is full of security holes.
