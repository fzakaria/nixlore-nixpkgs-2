From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.100 -> 1.1.181
Date: Thu, 14 Jul 2022 19:39:32 +0000
Message-ID: <181263.c1184827674@nixpkgs.nixlore.dev>
In-Reply-To: <181263@nixpkgs.nixlore.dev>
References: <181263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181263#issuecomment-1184827674
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you put nixpkgs=./. like before please.
It wont work if you're in the dir when you run it but it works perfectly from the root and more importantly via the passthru when using the maintainer script (nix-shell ./maintainers/scripts/update.nix --argstr package ryujinx) or via the r-ryantm bot

Huh, I was under the impression that line was still there. Not sure why that got removed, but I added it back :+1: 

Note that r-ryantm not updating it could also be caused by the update script failing without any arguments because of `set -u` before this patch, either way it should work now.
