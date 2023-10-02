From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 16:36:40 +0000
Message-ID: <258301.c1743349698@nixpkgs.nixlore.dev>
In-Reply-To: <258301@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#issuecomment-1743349698
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right that worked wonderfully. Would you mind seeing if your input issue is present with DOOM?

![screenshot-2023-10-02T12:29:01-04:00](https://github.com/NixOS/nixpkgs/assets/3400690/637a2849-54a4-4a46-87c9-3ab5a03d8b9c)

![screenshot-2023-10-02T12:29:17-04:00](https://github.com/NixOS/nixpkgs/assets/3400690/eaab23f7-4fe7-46d2-b31f-ba8b001051cd)


```
$ cat doom.conf 
[dosbox]
title=Doom

[dos]
ver=7.1
hard drive data rate limit=0
floppy drive data rate limit=0

[autoexec]
mount a doom
a:
doom

$ dosbox-x -conf doom.conf
```

I used DOOM from [here](https://archive.org/details/doom_dos)
