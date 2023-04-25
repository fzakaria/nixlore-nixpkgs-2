From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtmultimedia: fix build on aarch64-darwin
Date: Tue, 25 Apr 2023 15:08:20 +0000
Message-ID: <228151.c1521960153@nixpkgs.nixlore.dev>
In-Reply-To: <228151@nixpkgs.nixlore.dev>
References: <228151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228151#issuecomment-1521960153
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the qt 6.5 release note: https://www.qt.io/blog/qt-6.5-lts-released#qt-multimedia, the default backend for qtmultimedia is now ffmpeg instead of gstreamer. Shall we migrate to ffmpeg too? Supposedly it would also fix the build on darwin, as this pr originally intends.
