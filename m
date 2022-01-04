From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 04 Jan 2022 23:17:37 +0000
Message-ID: <141883.c1005242864@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#issuecomment-1005242864
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good news, there is a stable release for qtwebengine 6.2.2

> error: attribute 'qtlocation' missing

qtlocation is legacy from qt5, either it was removed in qt6, or it is not yet ported to qt6

starting compile of qtwebengine ... the source tarball has 350 megabytes 0__o

i added [pkgs/development/libraries/qt-6/packaging-qt6.md](https://github.com/milahu/nixpkgs/blob/qt-6-init/pkgs/development/libraries/qt-6/packaging-qt6.md)
as summary of common problems with qt6 packaging

edit:

> starting compile of qtwebengine

not really. currently working on ccache
