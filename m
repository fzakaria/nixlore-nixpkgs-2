From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.10.0_=E2=86=92_2.10.2?=
Date: Fri, 14 Oct 2022 17:49:30 +0000
Message-ID: <195748.c1279296686@nixpkgs.nixlore.dev>
In-Reply-To: <195748@nixpkgs.nixlore.dev>
References: <195748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195748#issuecomment-1279296686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably caused by the [removal of generated files from the tarball](https://gitlab.gnome.org/GNOME/libxml2/-/commit/b706824b612adb2c8255819c9a55e78b52774a3c) requiring us to build them ourselves. And that likely fails because expat is not available in the python used for the build.
