From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shiboken has broken pkgconfig file
Date: Mon, 07 Dec 2026 22:21:16 +0000
Message-ID: <151197.c7497973607@nixpkgs.nixlore.dev>
In-Reply-To: <151197@nixpkgs.nixlore.dev>
References: <151197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151197#issuecomment-7497973607
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correction to my close comment: it checked shiboken6. I have now checked shiboken2 itself: on current master, python312Packages.shiboken2 (5.15.17, from cache.nixos.org) ships a shiboken2.pc whose Libs line is -L${libdir} -lshiboken2.cpython-312-x86_64-linux-gnu, without the Python lib directory.
