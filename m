From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Fri, 18 Nov 2022 18:29:20 +0000
Message-ID: <201734.c1320386303@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320386303
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a crude example

I'll add that it's very crude. I've untangled the entangle function a bit by floating out `addEntangled`. See edited example above.
I think the pattern could be extracted into a higher order function, but I don't know if that will make things better or worse. Maybe it's best to adapt it to `__spliced` and avoid the indirection.
