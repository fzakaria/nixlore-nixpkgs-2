From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Sat, 22 Apr 2023 10:59:54 +0000
Message-ID: <220812.c1518602410@nixpkgs.nixlore.dev>
In-Reply-To: <220812@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#issuecomment-1518602410
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > LGTM, but remember to remove unsupported software from nixpkgs.
> > A warning should also be thrown, might be implemented with `lib.warn`:
> 
> This needs to be reverted because it does not go well with ofborg

reverted warnings back and rebased to master
