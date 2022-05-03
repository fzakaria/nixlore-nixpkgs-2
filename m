From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickemu: fix spice-gtk dependency
Date: Tue, 03 May 2022 12:29:46 +0000
Message-ID: <171311.c1116044120@nixpkgs.nixlore.dev>
In-Reply-To: <171311@nixpkgs.nixlore.dev>
References: <171311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171311#issuecomment-1116044120
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also get a flash of a VNC console before it goes away, which odd as well.
> 
> I am not sure what is causing this error, but I see it on the version of Quickemu I have installed as well, so it's probably fine, and due to some system change I recently had (maybe the Nvidia drivers broke again).

That's exactly why I needed to submit this PR, as the default SDL display isn't working for my main machine with Nvidia!

Did you use something like the following to use the spice display?

`quickemu --vm nixos-21.11-minimal.conf --display spice`
