From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 24 Apr 2022 11:36:22 +0000
Message-ID: <169296.c1107822780@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1107822780
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can not build qtwebengine to halfway, then failing on
> ../../../../../src/3rdparty/chromium/base/i18n/unicodestring.h:24:61: error: no matching function for call to 'std::__cxx11::basic_string<char16_t>::basic_string(const UChar*, size_t)'

But I found link to a patch from archlinux, pointing at https://code.qt.io/cgit/qt/qtwebengine-chromium.git/patch/?id=75f0f4eb that might be able to fix that.
