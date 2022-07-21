From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: pass --with-build-sysroot=/
Date: Thu, 21 Jul 2022 22:20:34 +0000
Message-ID: <181943.c1191990088@nixpkgs.nixlore.dev>
In-Reply-To: <181943@nixpkgs.nixlore.dev>
References: <181943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181943#issuecomment-1191990088
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin did not like it:
> 
> > impure path `//' used in link
> > collect2: error: ld returned 1 exit status
> 
> Will need to check why,

Don't immediately see how `//` sneaks into `ld` argument. Suspect linker spec. Turned the change back to only cross-compilers and cross-built compilers.
