From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Sat, 25 Nov 2023 13:48:05 +0000
Message-ID: <114514.c1826324872@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-1826324872
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x11-randr-fractional-scaling` is not a thing in vanilla Mutter:

https://gitlab.gnome.org/GNOME/mutter/-/blob/45.1/data/org.gnome.mutter.gschema.xml.in#L117-135

Apparently, Ubuntu patches Mutter to add this feature:

https://salsa.debian.org/gnome-team/mutter/-/blob/f0a4b16dd0a5d66d7b27fdf3de5bc61dbea5954e/debian/patches/ubuntu/x11-Add-support-for-fractional-scaling-using-Randr.patch
