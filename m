From: "ymrtech" <ymrtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium in container `Fontconfig error: Cannot load default config file: No such file: (null)`
Date: Tue, 31 Jan 2023 19:17:38 +0000
Message-ID: <176081.c1410932875@nixpkgs.nixlore.dev>
In-Reply-To: <176081@nixpkgs.nixlore.dev>
References: <176081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1410932875
X-GitHub-Login: ymrtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue in my nested VM.
Nixos host, nixos guest workstation VM.
Whenever this pops up, chrome (well, in my case, Brave) freezes entirely for a good 15-20 seconds.
I've been able to reproduce this issue any time I visit reddit and attempt to scroll down, for example.
This is followed by errors related to accessing memory and the GPU process crashing (not currently on that VM. can share logs if useful later.

Not seeing this problem on an Arch guest, so unfortunately this is a big limiting factor in using nixos as a workstation guest

If something in the previous comments solves the issue, can someone indiciate where I have to make that change manually by any chance? I am not familiar enough with nixos/linux perhaps to understand where to add these snippets of code.
Thanks
