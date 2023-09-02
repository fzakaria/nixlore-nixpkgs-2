From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal: no sixel support
Date: Sat, 02 Sep 2023 09:17:03 +0000
Message-ID: <252845.c1703775601@nixpkgs.nixlore.dev>
In-Reply-To: <252845@nixpkgs.nixlore.dev>
References: <252845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252845#issuecomment-1703775601
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean that we should add a `enableSixel` arg to terminals and use a overrided vte with sixel support when the arg is true?

> note that the sixel feature is [not supported by upstream](https://gitlab.gnome.org/GNOME/vte/-/commit/e0720853f59ebf54e022b4cd164de2d9b8a21fc1).

The vte lib is not our upstream. The blackbox and xfce terminal devs are our upstream. The sixel feature is supported by the terminal packages.
