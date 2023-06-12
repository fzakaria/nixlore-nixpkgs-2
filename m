From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Mon, 12 Jun 2023 09:37:13 +0000
Message-ID: <181347.c1586965461@nixpkgs.nixlore.dev>
In-Reply-To: <181347@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#issuecomment-1586965461
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @rvolosatovs @SuperSandro2000 anything needed for this PR to be merged?
> > 
> > 
> > I'll try to get this addressed today [#181347 (comment)](https://github.com/NixOS/nixpkgs/pull/181347#discussion_r959606806) and it should be good to go
> 
> @rvolosatovs any progress? wink

Getting back to this now, sorry for the delay - I have unarchived the source repository to be able to update the branch, but honestly not sure what to do about https://github.com/NixOS/nixpkgs/pull/181347#discussion_r959606806 I did a direct translation of upstream config here, if the intention is to "do things better" in the NixOS module, then it'd make sense to not change this one field semantics, but also other fields. I'd rather just stick with upstream, which would simplify things like e.g. migration from existing configs and further maintenance in case upstream changes something
