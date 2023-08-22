From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_kuma,kuma-cp,kuma-dp,kuma-experimental,kumactl:?= =?utf-8?q?_1.8.1_=E2=86=92_2.3.1?=
Date: Tue, 22 Aug 2023 06:43:25 +0000
Message-ID: <246651.c1687560499@nixpkgs.nixlore.dev>
In-Reply-To: <246651@nixpkgs.nixlore.dev>
References: <246651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246651#issuecomment-1687560499
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like you have to disable the tests if the build environment is darwin since it throws some errors about dns. After that it should be good to merge.
