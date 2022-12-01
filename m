From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper-test: support cross compilers
Date: Thu, 01 Dec 2022 04:48:05 +0000
Message-ID: <163117.c1333166148@nixpkgs.nixlore.dev>
In-Reply-To: <163117@nixpkgs.nixlore.dev>
References: <163117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163117#issuecomment-1333166148
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the platform restrictions and did a rebase, however `cc-wrapper-gcc` is now failing on `aarch64-linux`, complaining `error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory`, which, is in the rpath of the binary in question.
