From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: wayland support
Date: Fri, 03 Mar 2023 09:39:15 +0000
Message-ID: <219242.c1453241895@nixpkgs.nixlore.dev>
In-Reply-To: <219242@nixpkgs.nixlore.dev>
References: <219242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219242#issuecomment-1453241895
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouput of ```du -hc``` in the result directory wihtout the patch
```
13M	./bin
20K	./share/man/man4
168K	./share/man/man1
192K	./share/man
8,0K	./share/metainfo
820K	./share/wireshark/diameter
100K	./share/wireshark/wimaxasncp
1,6M	./share/wireshark/radius
640K	./share/wireshark/tpncp
12K	./share/wireshark/profiles/Bluetooth
12K	./share/wireshark/profiles/No Reassembly
8,0K	./share/wireshark/profiles/Classic
36K	./share/wireshark/profiles
60K	./share/wireshark/dtds
7,9M	./share/wireshark
12K	./share/applications
16K	./share/mime/packages
20K	./share/mime
8,0K	./share/icons/hicolor/16x16/mimetypes
8,0K	./share/icons/hicolor/16x16/apps
20K	./share/icons/hicolor/16x16
8,0K	./share/icons/hicolor/24x24/mimetypes
8,0K	./share/icons/hicolor/24x24/apps
20K	./share/icons/hicolor/24x24
12K	./share/icons/hicolor/64x64/mimetypes
12K	./share/icons/hicolor/64x64/apps
28K	./share/icons/hicolor/64x64
8,0K	./share/icons/hicolor/48x48/mimetypes
8,0K	./share/icons/hicolor/48x48/apps
20K	./share/icons/hicolor/48x48
8,0K	./share/icons/hicolor/32x32/mimetypes
8,0K	./share/icons/hicolor/32x32/apps
20K	./share/icons/hicolor/32x32
20K	./share/icons/hicolor/128x128/mimetypes
20K	./share/icons/hicolor/128x128/apps
44K	./share/icons/hicolor/128x128
40K	./share/icons/hicolor/256x256/mimetypes
52K	./share/icons/hicolor/256x256/apps
96K	./share/icons/hicolor/256x256
12K	./share/icons/hicolor/scalable/apps
16K	./share/icons/hicolor/scalable
268K	./share/icons/hicolor
280K	./share/icons
8,4M	./share
3,1M	./lib/wireshark/plugins/4.0/epan
36K	./lib/wireshark/plugins/4.0/codecs
20K	./lib/wireshark/plugins/4.0/wiretap
3,1M	./lib/wireshark/plugins/4.0
3,1M	./lib/wireshark/plugins
424K	./lib/wireshark/extcap
3,6M	./lib/wireshark
134M	./lib
154M	.
154M	total
```
with patch:
```
13M	./bin
20K	./share/man/man4
168K	./share/man/man1
192K	./share/man
8,0K	./share/metainfo
820K	./share/wireshark/diameter
100K	./share/wireshark/wimaxasncp
1,6M	./share/wireshark/radius
640K	./share/wireshark/tpncp
12K	./share/wireshark/profiles/Bluetooth
12K	./share/wireshark/profiles/No Reassembly
8,0K	./share/wireshark/profiles/Classic
36K	./share/wireshark/profiles
60K	./share/wireshark/dtds
7,9M	./share/wireshark
12K	./share/applications
16K	./share/mime/packages
20K	./share/mime
8,0K	./share/icons/hicolor/16x16/mimetypes
8,0K	./share/icons/hicolor/16x16/apps
20K	./share/icons/hicolor/16x16
8,0K	./share/icons/hicolor/24x24/mimetypes
8,0K	./share/icons/hicolor/24x24/apps
20K	./share/icons/hicolor/24x24
12K	./share/icons/hicolor/64x64/mimetypes
12K	./share/icons/hicolor/64x64/apps
28K	./share/icons/hicolor/64x64
8,0K	./share/icons/hicolor/48x48/mimetypes
8,0K	./share/icons/hicolor/48x48/apps
20K	./share/icons/hicolor/48x48
8,0K	./share/icons/hicolor/32x32/mimetypes
8,0K	./share/icons/hicolor/32x32/apps
20K	./share/icons/hicolor/32x32
20K	./share/icons/hicolor/128x128/mimetypes
20K	./share/icons/hicolor/128x128/apps
44K	./share/icons/hicolor/128x128
40K	./share/icons/hicolor/256x256/mimetypes
52K	./share/icons/hicolor/256x256/apps
96K	./share/icons/hicolor/256x256
12K	./share/icons/hicolor/scalable/apps
16K	./share/icons/hicolor/scalable
268K	./share/icons/hicolor
280K	./share/icons
8,4M	./share
3,1M	./lib/wireshark/plugins/4.0/epan
36K	./lib/wireshark/plugins/4.0/codecs
20K	./lib/wireshark/plugins/4.0/wiretap
3,1M	./lib/wireshark/plugins/4.0
3,1M	./lib/wireshark/plugins
424K	./lib/wireshark/extcap
3,6M	./lib/wireshark
134M	./lib
154M	.
154M	total
```
