From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 21:39:28 +0000
Message-ID: <259039.c1749687419@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749687419
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > It's nixos-**unstable**
> > 
> > 
> > This is also labelled for backporting, fwiw.
> 
> I didn't notice. I think that's unwise, at least not until this has had some good amount of baking time on unstable first to sniff out any potential issue. Thoughts?
> 
> cc @RaitoBezarius who added the backporting label

I think folks are (understandably) feeling a sense of urgency, given the security situation. While we do generally promise regular security backports for stable, I don't think we have much prior policy on what to do with slightly more ambitious mitigations like this.

I don't personally have a firm grasp of what our goals for stable are, so I don't know what the over/under should be. I do think "security mitigations for readily exploitable local privesc only ship on unstable" might be a slightly odd story to tell.
