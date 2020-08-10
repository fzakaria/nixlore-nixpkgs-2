From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Mon, 10 Aug 2020 20:12:38 +0000
Message-ID: <91930.c671564792@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-671564792
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to have a `julia.withPackages` interface - that would support building binary packages, and make the interpreter aware of them. I wish I was a bit more motivated to do this, but upstream disappoints me regarding the humble task of compiling Julia as is, with the right selection of a few system dependencies - no response at all at https://github.com/JuliaLang/julia/issues/36604 & https://github.com/JuliaLang/julia/pull/31215#issuecomment-662074132 . I'm also dis-motivated to explore this aspect, since their build system is of plain makefiles, and they keep patches of dependencies from so long ago, without documenting whether they are needed / used or not...
