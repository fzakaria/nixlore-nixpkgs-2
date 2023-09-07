From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Thu, 07 Sep 2023 07:23:23 +0000
Message-ID: <253638.c1709612987@nixpkgs.nixlore.dev>
In-Reply-To: <253638@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#issuecomment-1709612987
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The solution here is to add jimtcl to native build dependencies in case of cross compilation
> 
> we could use tcl instead. it has less dependencies and is deeper in the dependency graph. We could even add it unconditionally

That is a good idea... done.
