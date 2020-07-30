From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_frama-c:_21.0_(Scandium)_=E2=86=92_21.1_(Scandi?= =?utf-8?q?um)?=
Date: Thu, 30 Jul 2020 20:15:08 +0000
Message-ID: <91810.c666663778@nixpkgs.nixlore.dev>
In-Reply-To: <91810@nixpkgs.nixlore.dev>
References: <91810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91810#issuecomment-666663778
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just discovered that Frama-C 21+ in nixpkgs has WP plugin disabled because nixpkg's why3 is too old. Configure process didn't fail but simply disabled WP upon discovering why3's version.

I've addressed this in #94258
