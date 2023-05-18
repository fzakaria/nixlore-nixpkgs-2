From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] darwin.stdenv: Update to LLVM 15 and clang to 15.0.7
Date: Thu, 18 May 2023 19:59:16 +0000
Message-ID: <229786.c1553575625@nixpkgs.nixlore.dev>
In-Reply-To: <229786@nixpkgs.nixlore.dev>
References: <229786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229786#issuecomment-1553575625
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Gentle ping. Did you get further in fixing the recursion problem?
> 
> Sorry about the lack of updates here. I’ve been posting daily updates on Matrix.
> 

Thank you for the update!

> If that all works, I’ll clean up the PR and the mark it ready. I do want to move the CF hook into CF itself and apply it unconditionally, which I haven’t yet. The stdenv itself doesn’t use CF, so that should be okay to do. CF is only included as an `extraBuildInput`.

Moving the environment variables to CF sounds like what https://github.com/NixOS/nixpkgs/pull/230870 does. I mention it in case you need similar hacks to disable the hook during stdenv building.
