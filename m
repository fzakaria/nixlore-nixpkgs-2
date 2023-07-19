From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] update aws packages
Date: Wed, 19 Jul 2023 01:05:53 +0000
Message-ID: <243745.c1641219833@nixpkgs.nixlore.dev>
In-Reply-To: <243745@nixpkgs.nixlore.dev>
References: <243745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243745#issuecomment-1641219833
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think these updates have gone directly into master in the past - despite the rebuild count there aren't any heavyweight dependers AFAIK unless that has changed recently. Nothing wrong with going to staging to be safe though, it's up to you.

The previous time i updated these there were still under 500 rebuilds but now there's 537
```sh
$ rg "x86_64-linux" Changed\ Paths | wc -l
537
```
