From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale-systray: init at 2022-10-19
Date: Sat, 04 Mar 2023 17:24:41 +0000
Message-ID: <219502.c1454812407@nixpkgs.nixlore.dev>
In-Reply-To: <219502@nixpkgs.nixlore.dev>
References: <219502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219502#issuecomment-1454812407
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, confirmed - libayatana-appindicator doesn't build on darwin (`    platforms = platforms.linux;`).

I kinda have to wonder why one would want it on macos though, since the official client offers the same functionality.
