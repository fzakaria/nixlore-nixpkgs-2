From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 08 Sep 2024 08:20:12 +0000
Message-ID: <238386.c2336594534@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2336594534
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In can confirm that starting Kodi like

`flatpak run --env=TZDIR=/usr/share/zoneinfo tv.kodi.Kodi`

presents the right time.
