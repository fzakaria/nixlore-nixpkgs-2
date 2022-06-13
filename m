From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scanning with utsushi results in SIGPIPE after upgrade to 22.05
Date: Mon, 13 Jun 2022 22:10:56 +0000
Message-ID: <177572.c1154492166@nixpkgs.nixlore.dev>
In-Reply-To: <177572@nixpkgs.nixlore.dev>
References: <177572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177572#issuecomment-1154492166
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that utsushi reports version 0.65.0, which doesn't match the supposed version 3.65.0 in the channel.
Though it seems kinda plausible to me that utsushi just reports major version 0, as the rest matches?
```
$ utsushi version
utsushi (Utsushi) 0.65.0
Copyright (C) 2012-2015  SEIKO EPSON CORPORATION
License: GPL-3.0+
```
