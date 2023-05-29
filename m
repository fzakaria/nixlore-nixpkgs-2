From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypthon: moduralize so it can be called with other versions
Date: Mon, 29 May 2023 15:45:20 +0000
Message-ID: <234797.c1567290969@nixpkgs.nixlore.dev>
In-Reply-To: <234797@nixpkgs.nixlore.dev>
References: <234797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234797#issuecomment-1567290969
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't change the interface, because you still need to set `sourceVersion` regardless.

I'm working on nixpkgs-python that will build all versions of Python.
