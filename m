From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zef: 0.13.8 -> 0.14.2
Date: Thu, 22 Sep 2022 10:27:37 +0000
Message-ID: <190088.c1254830898@nixpkgs.nixlore.dev>
In-Reply-To: <190088@nixpkgs.nixlore.dev>
References: <190088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190088#issuecomment-1254830898
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there a runtime dependency missing?
> 
> Yes, don't package JVM support for rakudo, so zef-j can be removed.

Binaries zef-j and zef-js are still broken, do you want to fix these in a separate PR?
