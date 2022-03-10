From: "underscore-j" <underscore-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Thu, 10 Mar 2022 09:59:48 +0000
Message-ID: <163482.c1063874840@nixpkgs.nixlore.dev>
In-Reply-To: <163482@nixpkgs.nixlore.dev>
References: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482#issuecomment-1063874840
X-GitHub-Login: underscore-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using i3.

I just found out that the issue is related to Qt5 styles:
`qt5.platformTheme = "gnome"; qt5.style = "adwaita-dark"` crashes,
`qt5.platformTheme = "gtk2"; qt5.style = "gtk2"` works fine.

(I was wondering how a qt application would fail with GTK-related errors)
