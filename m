From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_scrypt:_1.3.0_=E2=86=92_1.3.1,_build_library,_e?= =?utf-8?q?nable_tests?=
Date: Tue, 15 Sep 2020 18:44:06 +0000
Message-ID: <98059.c692902957@nixpkgs.nixlore.dev>
In-Reply-To: <98059@nixpkgs.nixlore.dev>
References: <98059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98059#issuecomment-692902957
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd thing about this, is that it doesn't install the `crypto/crypto_scrypt.h` header like [the documentation says](https://www.tarsnap.com/scrypt.html), but debian also has it this way, not sure what we should do.

Also: Do we install `*.a` to `dev` or `lib`?
