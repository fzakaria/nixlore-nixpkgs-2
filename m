From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib3mf: fix building tests on aarch64-darwin
Date: Tue, 04 Jul 2023 05:20:02 +0000
Message-ID: <241186.c1619508973@nixpkgs.nixlore.dev>
In-Reply-To: <241186@nixpkgs.nixlore.dev>
References: <241186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241186#issuecomment-1619508973
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or just `sed -i "/CMAKE_OSX_ARCHITECTURES/d" CMakeLists.txt` unconditionally in `postPatch`.

Thank you for the suggestion. I used `substituteInPlace`, but I did this and the tests do build successfully.
