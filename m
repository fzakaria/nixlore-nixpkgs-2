From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager_dmenu: 1.6.0 -> 2.1.0
Date: Sun, 30 Jan 2022 12:22:40 +0000
Message-ID: <157342.c1025132028@nixpkgs.nixlore.dev>
In-Reply-To: <157342@nixpkgs.nixlore.dev>
References: <157342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157342#issuecomment-1025132028
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 

> packaging looks ok but the software itself might be a bit buggy. trying to change wifi network triggers issues

They changed the config format and that might be causing these issues.
Compare your ``~/.config/networkmanager-dmenu/config.ini`` to the included ``$out/share/config.ini.example`` to see what I mean.
