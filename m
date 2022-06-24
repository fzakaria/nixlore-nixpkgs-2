From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Fri, 24 Jun 2022 22:06:47 +0000
Message-ID: <177530.c1165980687@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1165980687
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is porting the previous qmake builder to qt6 so bad that we rather have 7 patches in this software?

fixing qmake would be the right thing to do
but since qmake is deprecated in qt6, i focussed on cmake and qmake2cmake

qmake would need patches for nix multi-prefix filesystem layout
similar to the cmake patches for qt6

with pyside6, pyqt6 is more-or-less legacy software
so i would not expect big changes
