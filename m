From: "rastersoft" <rastersoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nautilus-data
Date: Sun, 27 Aug 2023 13:52:26 +0000
Message-ID: <251437.c1694674481@nixpkgs.nixlore.dev>
In-Reply-To: <251437@nixpkgs.nixlore.dev>
References: <251437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251437#issuecomment-1694674481
X-GitHub-Login: rastersoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nautilus-data contains these files/folders:

```
/usr
/usr/share
/usr/share/doc
/usr/share/doc/nautilus-data
/usr/share/doc/nautilus-data/changelog.Debian.gz
/usr/share/doc/nautilus-data/copyright
/usr/share/glib-2.0
/usr/share/glib-2.0/schemas
/usr/share/glib-2.0/schemas/org.gnome.nautilus.gschema.xml
/usr/share/gnome-shell
/usr/share/gnome-shell/search-providers
/usr/share/gnome-shell/search-providers/org.gnome.Nautilus.search-provider.ini
/usr/share/icons
/usr/share/icons/hicolor
/usr/share/icons/hicolor/scalable
/usr/share/icons/hicolor/scalable/apps
/usr/share/icons/hicolor/scalable/apps/org.gnome.Nautilus.svg
/usr/share/icons/hicolor/symbolic
/usr/share/icons/hicolor/symbolic/apps
/usr/share/icons/hicolor/symbolic/apps/org.gnome.Nautilus-symbolic.svg
/usr/share/nautilus
/usr/share/nautilus/ontology
/usr/share/nautilus/ontology/nautilus.description
/usr/share/nautilus/ontology/nautilus.ontology
/usr/share/tracker3
/usr/share/tracker3/domain-ontologies
/usr/share/tracker3/domain-ontologies/org.gnome.Nautilus.domain.rule
```

The key file for DING is `/usr/share/glib-2.0/schemas/org.gnome.nautilus.gschema.xml`. (in fact, I'm surprised that nautilus can work without it...)
