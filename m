From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus Audio/Video Properties: Your GStreamer installation is missing a plug-in.
Date: Wed, 28 Dec 2022 02:22:52 +0000
Message-ID: <195936.c1366319131@nixpkgs.nixlore.dev>
In-Reply-To: <195936@nixpkgs.nixlore.dev>
References: <195936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195936#issuecomment-1366319131
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am having the same issue.
> When I try to use the option from @jtojnar but but I get error "error: undefined variable 'lib'"
> 
> So how do I make this work? Noob here -_-

You'll probably need to add the argument `lib` to the top of your configuration file. See my commit above for how I actually did this.
