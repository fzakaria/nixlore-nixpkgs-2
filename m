From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.33.0 -> 0.34.0
Date: Fri, 30 Sep 2022 17:34:08 +0000
Message-ID: <193341.c1263838011@nixpkgs.nixlore.dev>
In-Reply-To: <193341@nixpkgs.nixlore.dev>
References: <193341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1263838011
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW this update broke fzf for me.
> 
> ```
> ❯ fzf
> fatal error: mallocgc called without a P or outside bootstrapping
> runtime: panic before malloc heap initialized
> ```
> 
> Reverting this commit makes it work. I'm on nixos-unstable-small ([bd9f4f3](https://github.com/NixOS/nixpkgs/commit/bd9f4f3ae0332c546d6aa979cd832786f1b2f170)).

Same for me. I think this PR should be reverted until the problem is resolved, it renders the program useless.
