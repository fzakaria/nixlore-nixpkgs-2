From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages/libllvm:_do_not_include_static_arc?= =?utf-8?q?hives_when_shared_is_r=E2=80=A6?=
Date: Fri, 04 Mar 2022 11:13:52 +0000
Message-ID: <162607.c1059069991@nixpkgs.nixlore.dev>
In-Reply-To: <162607@nixpkgs.nixlore.dev>
References: <162607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162607#issuecomment-1059069991
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just did what I said yesterday and moved the archives to the `dev` output, which seems to work. I updated the commit message explaning why I think this is the way to go (C++ API is only exposed via the archives for static linking, not the dynlib).

I also manually confirmed that the nixos tests "login" and "sway" succeed, which already exercises those changes quite a bit. Currently my machine is evaluating the "xfce" test. Anything else I should do?
