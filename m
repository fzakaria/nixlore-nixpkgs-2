From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Mon, 03 Jan 2022 11:37:36 +0000
Message-ID: <152161.c1004034612@nixpkgs.nixlore.dev>
In-Reply-To: <152161@nixpkgs.nixlore.dev>
References: <152161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152161#issuecomment-1004034612
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on unstable.
My machine runs unstable @ 395879c28386e1abf20c7ecacd45880759548391
After running `insync start` the journal contains this entry:
```
kernel: .insync-wrapped[684952]: segfault at 1e8 ip 00007f6e10c1eed8 sp 00007ffc3d84fad0 error 4 in libpython3.7m.so.1.0[7f6e10ba3000+1b9000]
```
