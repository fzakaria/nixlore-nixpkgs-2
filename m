From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/toplevel: only pass `kernelParams` if `boot.kernel.enable`
Date: Fri, 04 Aug 2023 14:49:49 +0000
Message-ID: <246775.c1665736907@nixpkgs.nixlore.dev>
In-Reply-To: <246775@nixpkgs.nixlore.dev>
References: <246775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246775#issuecomment-1665736907
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks great!

Quick sanity check with ofborg:

@ofborg test simple
@ofborg test installer
@ofborg test docker-tools
@ofborg test nixos-containers-nested
@ofborg test nixos-containers-imperative
