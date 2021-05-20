From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Thu, 20 May 2021 14:10:22 +0000
Message-ID: <123515.c845158397@nixpkgs.nixlore.dev>
In-Reply-To: <123515@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#issuecomment-845158397
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The changes look like a large improvement to me. I made some small changes, the first two are minor nitpicks:
> 
>     1. Changed the title of the commit message, the first item should ideally be the exact attribute name.
> 
>     2. Changed the argument order. The canonical order in nixpkgs is: `lib`/`stdenv`, functions used in the derivation, native build inputs, build inputs, check inputs. Within each group, they are typically alphabetically sorted.
> 
>     3. I moved `rpath` into the `installPhase` scope with a `let`-binding. Having `rpath` as an argument to `stdenv` adds it as an environment variable in the builder. Scoping it keeps the environment clean :).
> 
> 
> Though, it seems that the icons and XDG desktop entries are not installed anymore (see the comment). Is there are particular reason for removing them?

Damn, I just stomped some of your changes. :( Let me see if I can rebuild them again.
