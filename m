From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis Add connection wait script to ensure connections can be made to redis
Date: Thu, 27 Aug 2020 10:23:19 +0000
Message-ID: <96453.c681862366@nixpkgs.nixlore.dev>
In-Reply-To: <96453@nixpkgs.nixlore.dev>
References: <96453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96453#issuecomment-681862366
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is the error we got:

![image](https://user-images.githubusercontent.com/3874017/91430839-c0a81700-e85f-11ea-99ab-b3b01ed9bc0a.png)

It's configured properly though:

![image](https://user-images.githubusercontent.com/3874017/91430886-d74e6e00-e85f-11ea-8b02-bc757c4921a3.png)

Note that postgres does this as well:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/postgresql.nix#L319

I'd call this a bug yes, but same for postgres. Why is it giving the ready signal while it's still loading?
