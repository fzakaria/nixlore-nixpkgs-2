From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlang: update to latest
Date: Mon, 15 May 2023 11:45:52 +0000
Message-ID: <231959.c1547702127@nixpkgs.nixlore.dev>
In-Reply-To: <231959@nixpkgs.nixlore.dev>
References: <231959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231959#issuecomment-1547702127
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now got the libgc.a error fixed, the file is in pkgsStatic.boehmgc
I now get another error
```
==================
vlang> tcc: error: undefined symbol 'sigsetjmp'
vlang> ...
```
no idea what that is about.
