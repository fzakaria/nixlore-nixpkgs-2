From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: darwin: apple silicon: linker fails with 'mktemp: illegal option -- p'
Date: Wed, 14 Jul 2021 13:00:13 +0000
Message-ID: <130132.c879870170@nixpkgs.nixlore.dev>
In-Reply-To: <130132@nixpkgs.nixlore.dev>
References: <130132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130132#issuecomment-879870170
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the issue.  It appears as though the error is with `-p` being passed to `mktemp`.  I can pass `-d` to `mktemp` fine:

```
matthew@matthews-air ~> mktemp -d
/var/folders/np/hdxg_hbs4xq3spsvdl1mx5m80000gn/T/tmp.2sER3xf3
```
