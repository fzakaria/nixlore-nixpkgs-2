From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avro-cpp: 1.8.2 -> 1.10.2
Date: Tue, 13 Jul 2021 12:51:51 +0000
Message-ID: <129416.c879060125@nixpkgs.nixlore.dev>
In-Reply-To: <129416@nixpkgs.nixlore.dev>
References: <129416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129416#issuecomment-879060125
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you take a look at the irods build failure, too?

I tried fixing that and it seems like we need to bump it to 4.2.9 . However,
that requires `nanodbc`, which is not packaged yet. I can make an issue for
that.

https://github.com/nanodbc/nanodbc
