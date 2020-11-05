From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 2.2.0 -> 2.3.0
Date: Thu, 05 Nov 2020 19:15:51 +0000
Message-ID: <102466.c722585081@nixpkgs.nixlore.dev>
In-Reply-To: <102466@nixpkgs.nixlore.dev>
References: <102466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102466#issuecomment-722585081
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> httpie 231 tests fail on darwin with sandbox enabled
> 
> https://termbin.com/zxhk

```
  doCheck = !stdenv.isDarwin
```
