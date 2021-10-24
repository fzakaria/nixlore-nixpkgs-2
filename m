From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Sun, 24 Oct 2021 21:15:55 +0000
Message-ID: <142218.c950396347@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-950396347
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies about the late reply, I got busy over the weekend.

> > Why are you changing lib.escapeShellArgs
> 
> `escapeShellArgs` is not needed anymore if we expand the variable during builder runtime in bash instead of inserting its value as a string literal at the nix level.

Ah, cool! Thanks for the contribution :+1:

> Is this changeset final and ready to be reviewed?

I think it is now :)
