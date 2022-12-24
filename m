From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow load libnss tcb module
Date: Sat, 24 Dec 2022 12:30:28 +0000
Message-ID: <207547.c1364522969@nixpkgs.nixlore.dev>
In-Reply-To: <207547@nixpkgs.nixlore.dev>
References: <207547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207547#issuecomment-1364522969
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks too much a hack to me, I would definitely not accept this change, for now you may set `$LD_LIBRARY_PATH` system wide to load custom nss modules.

At the moment I have not found another way :(
https://github.com/NixOS/nixpkgs/pull/111194 - this variant has not yet been implemented.
