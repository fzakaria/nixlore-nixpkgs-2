From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Mon, 08 May 2023 20:16:21 +0000
Message-ID: <205954.c1538991807@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1538991807
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now things segfault using or not using steam-run:

```
$ ./result/lib/insync/insync start --no-daemon
Segmentation fault (core dumped)
$ ./result/bin/insync start --no-daemon
$ # nothing
```

to be continued...
