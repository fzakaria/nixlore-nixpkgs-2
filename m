From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iniparser: tweak include path for compatibility
Date: Mon, 05 Dec 2022 14:21:50 +0000
Message-ID: <203388.c1337453781@nixpkgs.nixlore.dev>
In-Reply-To: <203388@nixpkgs.nixlore.dev>
References: <203388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203388#issuecomment-1337453781
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've had a quick look and e.g. Arch Linux doesn't seem to do this:
https://archlinux.org/packages/extra/x86_64/iniparser/

Fro Debian and Ubuntu, they are
```
/usr/include/iniparser/dictionary.h
/usr/include/iniparser/iniparser.h
```

https://packages.debian.org/bullseye/amd64/libiniparser-dev/filelist
https://packages.ubuntu.com/jammy/amd64/libiniparser-dev/filelist

There is also an upsream issue about this. See https://github.com/ndevilla/iniparser/issues/98. I think it's better to support both before it's resolved upstream.
