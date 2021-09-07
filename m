From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/md-to-db.sh: handle Docbook inclues in CommonMark
Date: Tue, 07 Sep 2021 15:23:37 +0000
Message-ID: <136987.c914403095@nixpkgs.nixlore.dev>
In-Reply-To: <136987@nixpkgs.nixlore.dev>
References: <136987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136987#issuecomment-914403095
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if I am doing something wrong.

@bobby285271 Sorry, it is confusing to embed markdown in markdown. You need to use it like this:
````
```{=docbook}
<xi:include href="rl-2111.section.xml" />
```
````
