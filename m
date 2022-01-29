From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-lib: 1.2.5.1 -> 1.2.6.1
Date: Sat, 29 Jan 2022 22:24:45 +0000
Message-ID: <154276.c1024997891@nixpkgs.nixlore.dev>
In-Reply-To: <154276@nixpkgs.nixlore.dev>
References: <154276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154276#issuecomment-1024997891
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@L-as Thanks for elaborating, I appreciate the context :+1:. 

> Why do the other distros not need to do this?

That's a good question. I don't know, but given how old the patch is, I wonder if a different solution has since been implemented upstream? Some googling led me [here](https://archlinux.org/packages/multilib/x86_64/lib32-alsa-lib/), though I'm not sure what to make of it.

For what it's worth, I don't even have 32bit support enabled.

> I propose just fixing the PulseAudio module not to make use of that functionality.

I'm still waiting on nixos-rebuild to finish, but once it's done, I can make a PR to remove the 32bit option from the PulseAudio module.
