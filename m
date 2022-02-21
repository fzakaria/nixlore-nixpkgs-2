From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_libxml2:_2.9.12_=E2=86=92_2.9.13?=
Date: Mon, 21 Feb 2022 21:43:37 +0000
Message-ID: <161071.c1047248262@nixpkgs.nixlore.dev>
In-Reply-To: <161071@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071#issuecomment-1047248262
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone from @NixOS/darwin-maintainers able to debug this?

I would guess either https://gitlab.gnome.org/GNOME/libxslt/-/commit/a2db8da1ac30d744eaa38e574bad9841af1d9b5d or https://gitlab.gnome.org/GNOME/libxslt/-/commit/b3076bccdb818caeea427d3e8fa6b148a77ae78a.

Though, I wonder how could it have ever worked when Python 3 support was only added in these commits.

**Edit:** [Homebrew](https://github.com/Homebrew/homebrew-core/blob/258db691b03bdad0a7bb49e1dcfacd5ca8835d7a/Formula/libxslt.rb) not up to date yet and they do not build Python bindings anyway.
