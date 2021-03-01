From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_cosmopolitan_libc_for_"=CE=B1c=CF=84=C2=B5=CE=B1lly_p=CE=B4?= =?utf-8?q?r=CF=84=CE=B1bl=CE=B5_=CE=B5x=CE=B5c=C2=B5=CF=84=CE=B1bl=CE=B5"?= =?utf-8?q?s?=
Date: Mon, 01 Mar 2021 00:52:20 +0000
Message-ID: <113195.c787565868@nixpkgs.nixlore.dev>
In-Reply-To: <113195@nixpkgs.nixlore.dev>
References: <113195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113195#issuecomment-787565868
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hack around the problem:

```
#!@shell@
cp @original@ $TMP/@name@
chmod +w $TMP/@name@
exec @name@ "$@"
```
