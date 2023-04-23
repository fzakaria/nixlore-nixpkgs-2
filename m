From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 applications: Plugin uses incompatible Qt library
Date: Sun, 23 Apr 2023 12:53:22 +0000
Message-ID: <227795.c1519060837@nixpkgs.nixlore.dev>
In-Reply-To: <227795@nixpkgs.nixlore.dev>
References: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795#issuecomment-1519060837
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the suggested use of qt.conf, as environment variables are really annoying. But according to the doc: https://doc.qt.io/qt-6/qt-conf.html#format-and-location, there is nothing like a global qt.conf (e.g. /etc/qt.conf), how can we apply it to all programs on a nixos system?
