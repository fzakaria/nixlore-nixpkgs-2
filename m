From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport action: run only when the label starts with 'backport'
Date: Mon, 25 Jul 2022 11:18:22 +0000
Message-ID: <126825.c1193917599@nixpkgs.nixlore.dev>
In-Reply-To: <126825@nixpkgs.nixlore.dev>
References: <126825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126825#issuecomment-1193917599
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar 

Seems this label condition stopped working at some point, now it is running for every merged PR.

e.g.

https://github.com/NixOS/nixpkgs/pull/182370
https://github.com/NixOS/nixpkgs/runs/7498116953

@winterqt You may be interested in taking a look at it?
