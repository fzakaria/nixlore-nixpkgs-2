From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: remove qtwebkit
Date: Mon, 21 Nov 2022 14:15:47 +0000
Message-ID: <202024.r1188315842@nixpkgs.nixlore.dev>
In-Reply-To: <202024@nixpkgs.nixlore.dev>
References: <202024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202024#pullrequestreview-1188315842
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just tested this with no issues on unstable. This should be merged as soon as possible since this exception is getting raised on the latest unstable release:  `Package ‘qtwebkit-5.212.0-alpha4’ in /nix/store/0p5dnqxcz5zwkn24mjaysddx6j3q269i-source/pkgs/development/libraries/qt-5/qtModule.nix:72 is marked as insecure, refusing to evaluate.`


---

[This](https://bugs.gentoo.org/750899) Gentoo bug report talks about `qtwebkit` dependency in teamviewer and that it works. No talks about `15.35.7`.

Reviewed-by: rhoriguchi <rhoriguchi@users.noreply.github.com>
