From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Sun, 24 Jul 2022 06:18:38 +0000
Message-ID: <182643.c1193255801@nixpkgs.nixlore.dev>
In-Reply-To: <182643@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#issuecomment-1193255801
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of that @SuperSandro2000 !

I tried your branch locally and it works. I also tried to replace `npm run build` with `yarn build` and works as well.

Don't you think we should take the opportunity to update the build script and use yarn for building?

Check the [official installation procedure](https://docs.hedgedoc.org/setup/manual-setup/), I think we should follow those steps.

And I also think that we should do that in another PR. Let's scope this PR correctly and update the installation steps in another one. WDYT ?
