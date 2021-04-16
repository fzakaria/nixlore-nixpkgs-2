From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: build without jit by default
Date: Fri, 16 Apr 2021 19:37:54 +0000
Message-ID: <119506.c821519371@nixpkgs.nixlore.dev>
In-Reply-To: <119506@nixpkgs.nixlore.dev>
References: <119506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119506#issuecomment-821519371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What about those 'some gems' mentioned in the comment?
> 
> AFAIK there are no gems that depend on Ruby's jit
> cc: @doronbehar author of the comment [f59f043](https://github.com/NixOS/nixpkgs/commit/f59f04352aace7ba228695de0ec8e716ce82134f)

TBH I don't know how many ruby jems need JIT support, that's why I kept it enabled by default. I personally won't mind the potential breakage, but some people might, so :man_shrugging: .
