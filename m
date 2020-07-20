From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig_210: remove package
Date: Mon, 20 Jul 2020 23:30:42 +0000
Message-ID: <93562.c661439123@nixpkgs.nixlore.dev>
In-Reply-To: <93562@nixpkgs.nixlore.dev>
References: <93562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93562#issuecomment-661439123
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a lot more of (now possibly unused) code - there's `make-fonts-conf.xsl` used to post-massage fontconfigs `/etc/fonts/font.conf` file to include `fontDirectories` - and to load files from the versioned subdir.

This is also exposed as `makeFontsConf` (which seems to be used in various places)

For now I decide to keep this, to not change too much at once, but I assume we might want to remove the configVersion parts in there, too.
