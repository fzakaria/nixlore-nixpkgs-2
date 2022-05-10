From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: add libintl dependency on darwin
Date: Tue, 10 May 2022 08:02:33 +0000
Message-ID: <172230.c1122060709@nixpkgs.nixlore.dev>
In-Reply-To: <172230@nixpkgs.nixlore.dev>
References: <172230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172230#issuecomment-1122060709
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If dbus should not be used on OSX, it seems we need to disable it explicitly. 

Ignore what I said before. Dbus is used both for Homebrew and MacPorts.

I still think this is mostly unnecessary for macOS, but if it builds and works we should keep it.
