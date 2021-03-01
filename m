From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 01 Mar 2021 14:44:24 +0000
Message-ID: <110491.c788002025@nixpkgs.nixlore.dev>
In-Reply-To: <110491@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#issuecomment-788002025
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > documenting how to use libs from GitHub repositories
> > 
> > 
> > I think that's fine. The python section also has references to concrete PyPi versions of some packages. Or what exactly is bothering you?
> 
> I feel this might discourage people from contributing to `agdaPackages`.

Because they will then find it too easy to simply pin versions on their own? I wouldn't be afraid of that. They should use `agdaPackages` because it offers additional value above pinning versions yourself: Namely compatibility between libraries and agda versions.
