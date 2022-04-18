From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Mon, 18 Apr 2022 18:34:12 +0000
Message-ID: <141883.c1101639631@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1101639631
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lack of this particular patch should be the root cause: https://github.com/NickCao/nixpkgs/blob/qt6/pkgs/development/libraries/qt-5/5.12/qtbase.patch.d/0010-qtbase-qtpluginpath.patch

This patch caused a lot of headaches for Qt 5 and in the strongest way possible, I would encourage us **not** to make that mistake again. Maintainers should set up the correct wrappers for their applications.
