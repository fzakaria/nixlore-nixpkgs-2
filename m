From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Mon, 06 Feb 2023 02:01:40 +0000
Message-ID: <214765.c1418385921@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418385921
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing us introducing `QMAKE_LRELEASE`, this ought to be a upstream envvar. Should https://github.com/NixOS/nixpkgs/blob/216fbe09999764469066b1ccf05dcff45cf078e7/pkgs/development/libraries/qt-5/hooks/qttools-setup-hook.sh alone be enough?
Edit: it's not working.
