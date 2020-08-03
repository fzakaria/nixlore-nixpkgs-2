From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_meson:_0.54.2_=E2=86=92_0.55.0?=
Date: Mon, 03 Aug 2020 21:04:15 +0000
Message-ID: <93011.c668241155@nixpkgs.nixlore.dev>
In-Reply-To: <93011@nixpkgs.nixlore.dev>
References: <93011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93011#issuecomment-668241155
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just merge and hope for the best. We can make the cross file unconditionally contain stuff like 
```
qmake = '${stdenv.cc.hostPrefix}qmake'
```
which I think will work.
