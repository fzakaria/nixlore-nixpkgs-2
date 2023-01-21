From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start Amarok from the icon in the KDE menu
Date: Sat, 21 Jan 2023 02:57:44 +0000
Message-ID: <211785.c1399159983@nixpkgs.nixlore.dev>
In-Reply-To: <211785@nixpkgs.nixlore.dev>
References: <211785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211785#issuecomment-1399159983
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dbus service isn't there. A quick workaround:

1. copy the org.kde.amarok.desktop file to `~/.local/share/applications`
2. remove the dbusactivatible line from the file
3. run `kbuildsycoca5`

You should then be able to launch it normally.
