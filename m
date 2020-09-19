From: "gperciva" <gperciva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_scrypt:_1.3.0_=E2=86=92_1.3.1,_build_library,_e?= =?utf-8?q?nable_tests?=
Date: Sat, 19 Sep 2020 21:04:20 +0000
Message-ID: <98059.c695355910@nixpkgs.nixlore.dev>
In-Reply-To: <98059@nixpkgs.nixlore.dev>
References: <98059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98059#issuecomment-695355910
X-GitHub-Login: gperciva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann has correctly summarized scrypt's position about `scrypt_kdf()`: that's the intended public API for `libscrypt-kdf`.  `crypto_scrypt()` was the function to use before we had a library, when people just copied our files into their projects directly.

We'll be updating our `README.md` and website soon.
