From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 01:58:18 +0000
Message-ID: <104094.c730074959@nixpkgs.nixlore.dev>
In-Reply-To: <104094@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#issuecomment-730074959
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > are you aware of any timelines on docker 20.* getting released?
> 
> No but I assume it could take a month.

Okay. So I propose we keep this PR as-is (disable unified cgroup when you enable docker), and we can remove this once docker has landed and supports it.

> > Would you be up to packaging their rc, to see how it behaves?
> 
> I can get it to build but for testing I miss experience.

`nixosTests.docker` should probably be enough to verify basic functionality, and once that works, people could take a more closer look in that new PR :-)
