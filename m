From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Aug 2023 18:21:08 +0000
Message-ID: <199599.c1681078926@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1681078926
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this change makes sense, but I'm also not confident verifying a security change like this (all I did was adding `argc >= 1` check). Most of those checks probably don't really add value, but setuid programming is tricky...
