From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: mesa on darwin
Date: Thu, 24 Aug 2023 22:48:26 +0000
Message-ID: <233265.c1692512270@nixpkgs.nixlore.dev>
In-Reply-To: <233265@nixpkgs.nixlore.dev>
References: <233265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233265#issuecomment-1692512270
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to go the opposite direction and enable mesa on darwin again. There are quite a few packages that depend on this, I'm specifically looking at python packages that do rendering with libGL and rely on pyglet, moderngl or screeninfo for that. Granted those are marked broken on darwin right now as well, but I would like to fix that, and if mesa is removed from nixpkgs, that would bar me from doing that work.

I'm uncertain if it's easily possible to build libGL for darwin separately, but that might be useful in its own right.

@yu-re-ka you meantioned in the other ticket:

>  I even created a hack that would have made mesa 23.1 build on darwin

do you still have the code for that?
