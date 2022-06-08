From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic-rest-server: prometheusNoAuth flag
Date: Wed, 08 Jun 2022 18:29:02 +0000
Message-ID: <171238.c1150252430@nixpkgs.nixlore.dev>
In-Reply-To: <171238@nixpkgs.nixlore.dev>
References: <171238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171238#issuecomment-1150252430
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think `extraFlags` is good enough.

Wouldn't this be true for like every flag? Imho, this results in an ugly mixed configuration between "nixified" options and a list of `extraFlags`. I'd second @bachp's question when which should be used.
