From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoSubmodule with runVend gets stuck in a loop and eats all my disk space when trying to package Filecoin
Date: Mon, 23 Nov 2020 23:21:13 +0000
Message-ID: <104691.c732482959@nixpkgs.nixlore.dev>
In-Reply-To: <104691@nixpkgs.nixlore.dev>
References: <104691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104691#issuecomment-732482959
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably caused by this:

https://github.com/filecoin-project/lotus/blob/v1.2.1/go.mod#L149
```
replace github.com/filecoin-project/lotus => ./
```
