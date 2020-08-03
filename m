From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brother: init at 0.1.14
Date: Mon, 03 Aug 2020 14:34:57 +0000
Message-ID: <94568.c668057659@nixpkgs.nixlore.dev>
In-Reply-To: <94568@nixpkgs.nixlore.dev>
References: <94568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94568#issuecomment-668057659
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I set pytest-toransync to >=3.5.

The python3.7 version of brother is failing in asynctest, which has had its test disabled for 3.8, which is apparently also necessary for 3.7, see 25b91c2059b04268e70c5d73aac661f85bef48f6.
