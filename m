From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 12.0.5 -> 12.1.0
Date: Wed, 24 Aug 2022 19:42:02 +0000
Message-ID: <188109.c1226167510@nixpkgs.nixlore.dev>
In-Reply-To: <188109@nixpkgs.nixlore.dev>
References: <188109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188109#issuecomment-1226167510
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should absolutely backport this to stable, but it requires a few other commits: [e372486](https://github.com/NixOS/nixpkgs/commit/e37248668b483ea8076390df42b01b766a43a57f) and [12d74e3](https://github.com/NixOS/nixpkgs/commit/12d74e3abf8392898411d209096484516c2887ca)
> > Cc: @kjeremy
> 
> Yes absolutely. I'm surprised that those didn't make it to 22.05 because they are on 21.11. In fact I see #177046 was never merged. Let me see if I can get someone to push that through.
> 
> #188179 was also never merged.
> 
> I think that once those two are merged this should be backported

These have now been merged into 22.05 so we should be able to backport.
