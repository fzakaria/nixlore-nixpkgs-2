From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rex: mark broken
Date: Wed, 16 Aug 2023 04:05:33 +0000
Message-ID: <247620.c1679927185@nixpkgs.nixlore.dev>
In-Reply-To: <247620@nixpkgs.nixlore.dev>
References: <247620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247620#issuecomment-1679927185
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > There is a fix [t-rex-tileserver/t-rex@faa79c7](https://github.com/t-rex-tileserver/t-rex/commit/faa79c77a95db849bf7adf5e2d598580c8e17f73)
> > 
> > 
> > which doesn't fix `Cargo.lock`
> 
> Can we patch `Cargo.lock`?

No, that would add too many lines of code to Nixpkgs.
Let's fix it when upstream makes a new release.
