From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkcord4: 0.0.12 -> 0.0.16-1
Date: Sat, 25 Nov 2023 08:13:09 +0000
Message-ID: <259394.c1826250808@nixpkgs.nixlore.dev>
In-Reply-To: <259394@nixpkgs.nixlore.dev>
References: <259394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259394#issuecomment-1826250808
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@diamondburned Vendoring is currently broken with v0.0.16, but I don't know in which dependency. Is there a way to find that out?

```
go: downloading github.com/diamondburned/gotkit v0.0.0-20231117094938-ace9cfa5e044
go: downloading github.com/diamondburned/adaptive v0.0.2-0.20221227093656-fa139be203a8
go: downloading github.com/diamondburned/arikawa/v3 v3.3.1-0.20230609054540-4224b93c4e01
go: downloading github.com/diamondburned/chatkit v0.0.0-20231117102020-f172e4a1e35d
go: downloading github.com/diamondburned/gotk4/pkg v0.0.6-0.20231117083507-eb41da62b149
go: downloading github.com/diamondburned/ningen/v3 v3.0.1-0.20231114075203-ff2cd6b90304
go: downloading github.com/pkg/errors v0.9.1
go: downloading github.com/diamondburned/gotk4-adwaita/pkg v0.0.0-20231117093505-26f1789529b0
go: downloading github.com/ianlancetaylor/cgosymbolizer v0.0.0-20220405231054-a1ae3e4bba26
go: downloading github.com/dustin/go-humanize v1.0.0
go: downloading github.com/enescakir/emoji v1.0.0
go: downloading github.com/sahilm/fuzzy v0.1.0
go: downloading github.com/yuin/goldmark v1.5.6
go: downloading golang.org/x/image v0.0.0-20220902085622-e7cb96979f69
go: downloading golang.org/x/sync v0.0.0-20220722155255-886fb9371eb4
go: downloading golang.org/x/time v0.0.0-20210723032227-1f47c861a9ac
go: downloading github.com/gorilla/websocket v1.4.2
go: downloading go4.org v0.0.0-20200411211856-f5505b9728dd
go: downloading github.com/leonelquinteros/gotext v1.5.3-0.20230829162019-37f474cfb069
go: downloading github.com/yalue/merged_fs v1.2.3
go: downloading github.com/alecthomas/chroma v0.10.0
go: downloading github.com/zalando/go-keyring v0.2.1
go: downloading golang.org/x/crypto v0.1.0
go: downloading github.com/gorilla/schema v1.2.0
go: downloading github.com/twmb/murmur3 v1.1.3
go: downloading go4.org/unsafe/assume-no-moving-gc v0.0.0-20230525183740-e7c30c78aeb2
go: downloading golang.org/x/text v0.4.0
go: downloading github.com/alessio/shellescape v1.4.1
go: downloading github.com/danieljoos/wincred v1.1.0
go: downloading github.com/godbus/dbus/v5 v5.0.6
go: downloading github.com/dlclark/regexp2 v1.4.0
go: pattern codeblock_test_want.txt: no matching files found
```
