From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd configuration is order-sensitive but the order is not being preserved
Date: Sat, 30 Sep 2023 09:40:37 +0000
Message-ID: <258083.c1741726777@nixpkgs.nixlore.dev>
In-Reply-To: <258083@nixpkgs.nixlore.dev>
References: <258083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258083#issuecomment-1741726777
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that would work. Though, I think that it's possible to preserve the order by using arrays instead of dictionaries.

E.g. 

```
settings = [
 {main = {capslock = ...}}
  {"capslock:C" = {h = ...}}
]
```
