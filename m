From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Mon, 05 Jun 2023 12:39:22 +0000
Message-ID: <235970.c1576713080@nixpkgs.nixlore.dev>
In-Reply-To: <235970@nixpkgs.nixlore.dev>
References: <235970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235970#issuecomment-1576713080
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same warning was wrongly used for releases newer than a certain version, there it's not really possible to have that warning

Gotcha, that was the piece of information I was looking for (might be worth putting it into the commit message). Thanks!

> Should this also be backported to 22.11?

Yeah I guess since https://github.com/NixOS/nixpkgs/pull/235169 was backported to 22.11 this should as well.
