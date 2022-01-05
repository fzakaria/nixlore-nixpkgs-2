From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: inline patch
Date: Wed, 05 Jan 2022 12:36:21 +0000
Message-ID: <153489.c1005649540@nixpkgs.nixlore.dev>
In-Reply-To: <153489@nixpkgs.nixlore.dev>
References: <153489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153489#issuecomment-1005649540
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What's the advantage? The URL won't 404, will it?
> 
> It might get GC'ed eventually, if the branch containing it is removed (or force-pushed). I think it's safer to inline it.

What about appending `.patch` to the github PR:
[https://github.com/GoldenCheetah/GoldenCheetah/pull/3590.patch](https://github.com/GoldenCheetah/GoldenCheetah/pull/3590.patch)
