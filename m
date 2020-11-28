From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC fixing build-mix
Date: Sat, 28 Nov 2020 01:46:18 +0000
Message-ID: <105002.c735025988@nixpkgs.nixlore.dev>
In-Reply-To: <105002@nixpkgs.nixlore.dev>
References: <105002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105002#issuecomment-735025988
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DianaOlympos If I understand correcty.
- There is nobody with merge right that is working in the BEAM space. I'm new to the community. Is it hard to get someone to get merge rights? Are there 10 people only with merge rights or more like 100?
- The nix community would prefer a tool that would do a lot of what the package managers already does. This is a problem since the mix.lock format has never been publicly stated as stable.

I think we should try to merge something like fetchMix then.
The second step would be to integrate the changes to the buildMix, to get it to build properly.

If you think this can be merged, I'm all for trying. Who do you think would be the best candidate to help us merge it?

@hauleth we will probably take a lot of the work you have done. My impression is that you don't want to be involved in maintaining this, that's perfectly fine! I hope I'm not misunderstanding your consent to us using your work.
