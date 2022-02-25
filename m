From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_appstream:_0.14.4_=E2=86=92_0.15.2?=
Date: Fri, 25 Feb 2022 15:51:46 +0000
Message-ID: <161837.c1050971796@nixpkgs.nixlore.dev>
In-Reply-To: <161837@nixpkgs.nixlore.dev>
References: <161837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161837#issuecomment-1050971796
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we have too old clang not supporting the C++14 attribute syntax? **Edit:** looks like it targets `gnu++14`:

https://github.com/ximion/appstream/blob/2f05e82a6c0b282e57d49db17c987ff3a9cba654/meson.build#L3
