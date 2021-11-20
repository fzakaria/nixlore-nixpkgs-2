From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk2:_2.24.32_=E2=86=92_2.24.33?=
Date: Sat, 20 Nov 2021 16:32:03 +0000
Message-ID: <138797.c974675421@nixpkgs.nixlore.dev>
In-Reply-To: <138797@nixpkgs.nixlore.dev>
References: <138797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138797#issuecomment-974675421
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the continued gimp failure is down to gimp using `GDK_OSX_BIG_SUR` rather than `GDK_OSX_BIGSUR`, so even if we added the patch to our gtk2, we'd need to mangle gimp in some way.
