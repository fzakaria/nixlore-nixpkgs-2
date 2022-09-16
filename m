From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Fri, 16 Sep 2022 12:55:43 +0000
Message-ID: <190114.c1249332096@nixpkgs.nixlore.dev>
In-Reply-To: <190114@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#issuecomment-1249332096
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Do we not need `autoPatchelfHook` on Linux?
> > 
> > 
> > I only tested the linux install inside a container, there was no issue there, I'll try it out tonight on my home Nixos.
> 
> Tested it on NixOs as well, the tool just works, no `autoPatchelfHook` needed.

Right, must be statically linked then.
