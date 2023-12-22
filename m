From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: sent a warning and alias it to transmission_3
Date: Fri, 22 Dec 2023 12:25:33 +0000
Message-ID: <258058.c1867628040@nixpkgs.nixlore.dev>
In-Reply-To: <258058@nixpkgs.nixlore.dev>
References: <258058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258058#issuecomment-1867628040
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking of the nixos module, it seems there are 2 open PRs trying to change there things: https://github.com/NixOS/nixpkgs/pull/267319 and https://github.com/NixOS/nixpkgs/pull/235388 . 

> `rename-partial-files = true;`
> `lpd-enabled = false;`

@bb2020 are you trying to say that setting these may reduce the chance for the bugs reported in https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1485097961 to appear?
