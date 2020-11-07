From: "licensed" <licensed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] electrum: qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
Date: Sat, 07 Nov 2020 16:17:36 +0000
Message-ID: <99982.c723464643@nixpkgs.nixlore.dev>
In-Reply-To: <99982@nixpkgs.nixlore.dev>
References: <99982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99982#issuecomment-723464643
X-GitHub-Login: licensed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solved this way:
export QT_PLUGIN_PATH=/usr/lib/qt/plugins
