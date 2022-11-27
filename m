From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Fix SSL error "unexpected eof while reading"
Date: Sun, 27 Nov 2022 18:54:32 +0000
Message-ID: <203227.c1328316566@nixpkgs.nixlore.dev>
In-Reply-To: <203227@nixpkgs.nixlore.dev>
References: <203227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203227#issuecomment-1328316566
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had time to test this myself and the error is indeed gone with this patch:
```
Socket error: secure read from imap.gmail.com (64.233.184.108:993): error:0A000126:SSL routines::unexpected eof while reading
```
