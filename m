From: "sneakrz" <sneakrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sun, 28 Jan 2024 02:22:09 +0000
Message-ID: <188719.c1913417110@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1913417110
X-GitHub-Login: sneakrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @colino17 libedgetpu package worked great for a couple months but now flatbuffers and libcoraltpu aren't building because of the switch to gcc13. Setting gcc12Stdenv seems to fix the issue.
> > 
> > 
> > Never mind my previous comment. I was able to get my PCIe Coral working with the gasket kernel module via the unstable channel. I thought I'd need libedgetpu as well, but Frigate is working, and discovering both TPUs- so wonderful.
> 
> I would keep an eye on your Frigate logs. I initially went down a similar route with only gasket on the host and thought I had everything working, but I remember there being some issue where my PCIE Coral kept disconnecting even though it was initially recognized. I didn't notice it for the longest time as I also had a USB Coral which was picking up the slack. Perhaps this is fixed now and working properly with that type of configuration.
> 
> I think ultimately I'm going to migrate to dual USB Corals to avoid these types of issues entirely.

Just a little update for anyone interested:
It's been a few days, and all is going well so far. Unfortunately, I have rebooted a few times, but not due to any issues. I have a dual TPU with one dedicated to Frigate and the other dedicated to Scrypted. It's had no problems at this point. This guy is thrilled. New to Nix and loving it.
