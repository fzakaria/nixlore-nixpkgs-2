From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Sat, 03 Jun 2023 12:23:52 +0000
Message-ID: <234463.c1574909921@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463#issuecomment-1574909921
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar
```
>> cat popularity-contest.sh
#! /bin/sh -eu
feature=$1
echo -n "support $feature: "
git grep -i "$1support" | wc -l
echo -n "with $feature: "
git grep -i "with$1" | wc -l
echo -n "enable $feature: "
git grep -i "enable$1" | wc -l
```
