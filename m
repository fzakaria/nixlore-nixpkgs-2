From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 18 Apr 2022 15:59:36 +0000
Message-ID: <141883.c1101521629@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101521629
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Still having some trouble in getting IME (fcitx5) to work.~~ export QT_PLUGIN_PATH=/run/current-system/sw/lib/qt-6.3.0/plugins fixes the issue.
The lack of this particular patch should be the root cause: https://github.com/NickCao/nixpkgs/blob/qt6/pkgs/development/libraries/qt-5/5.12/qtbase.patch.d/0010-qtbase-qtpluginpath.patch
