From: "lagunoff" <lagunoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with RDRAND on AMD Ryzen
Date: Wed, 05 Jan 2022 22:36:54 +0000
Message-ID: <152270.c1006132754@nixpkgs.nixlore.dev>
In-Reply-To: <152270@nixpkgs.nixlore.dev>
References: <152270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152270#issuecomment-1006132754
X-GitHub-Login: lagunoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova I tried to set the property you posted, run `nixos-rebuild` using old `nixos-20.09` channel, then reboot and tried to upgrade to `nixos-21.11` and still had same error 
```sudo nixos-rebuild boot
building Nix...
building the system configuration...
terminate called after throwing an instance of 'std::runtime_error'
  what():  random_device: rdrand failed
```
actually I did a mistake in original report — the problem occurs when I try to install new system, not when I start it. I suppose the firmware comes with new kernel, I never had to installed it previously, I don't know how to check and how to update the firmware. Thanks for help @LunNova do you have any more ideas what I should try?
