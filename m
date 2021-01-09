From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openiscsi: 2.1.2 -> 2.1.3
Date: Sat, 09 Jan 2021 08:20:50 +0000
Message-ID: <108821.r564693605@nixpkgs.nixlore.dev>
In-Reply-To: <108821@nixpkgs.nixlore.dev>
References: <108821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108821#pullrequestreview-564693605
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/108821#issuecomment-757114310)
- [x] executables tested on x86_64

```bash
$ ./openiscsi/bin/iscsiadm --help
iscsiadm -m discoverydb [-hV] [-d debug_level] [-P printlevel] [-t type -p ip:port -I ifaceN ... [-Dl]] | [[-p ip:port -t type] [-o operation] [-n name] [-v value] [-lD]] 
iscsiadm -m discovery [-hV] [-d debug_level] [-P printlevel] [-t type -p ip:port -I ifaceN ... [-l]] | [[-p ip:port] [-l | -D]] 
[...]
```

Please update `license = licenses.gpl2;` to `gpl2Plus`. `gpl2` is obsolete and upstream is mentioning [`or (at your option) any later version`](https://github.com/open-iscsi/open-iscsi/blob/a8fcb3737cabcf79a3a3663f43930a158d606782/usr/iser.c). Thanks.

Otherwise, looks good to me.
