From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocclr: fix build (no OpenCL library is required)
Date: Fri, 07 Aug 2020 15:55:59 +0000
Message-ID: <94871.c670586191@nixpkgs.nixlore.dev>
In-Reply-To: <94871@nixpkgs.nixlore.dev>
References: <94871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94871#issuecomment-670586191
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something I noticed when fixing this in the overlay is that there is a warning or error printed by the `cmake` `setup-hook.sh`.

I noticed that too, the `grep` error, right? I think it stems from this PR:

https://github.com/NixOS/nixpkgs/pull/93166#issuecomment-670585962
