From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.scandir: test failures on aarch64-darwin
Date: Fri, 23 Sep 2022 17:39:36 +0000
Message-ID: <156807.c1256493281@nixpkgs.nixlore.dev>
In-Reply-To: <156807@nixpkgs.nixlore.dev>
References: <156807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156807#issuecomment-1256493281
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that I've got your attention: 

Did you fail to reach me some other way? :)

> Wasn't this closed by https://github.com/NixOS/nixpkgs/pull/155251

I don't think so, at least. It doesn't affect a _ton_ of packages at this point, but resholve isn't the only one. At minimum, gimp, a bunch of gimp plugins, and monogodb all depend on scandir and are successfully building on x86_64-darwin but not on aarch64-darwin. I haven't tried to confirm why (I don't maintain them and don't have an aarch64-darwin system to directly test this stuff out on yet), but I imagine it's the same cause since the x86 builds work.

> I don't expect any further work on this.

Certainly possible. I'm not sure if anyone is trying to use gimp or mongodb on aarch64 macs; I've hoped/assumed that as the number of those out in the wild increase that someone who actually has the hardware to pick at this will be affected.

> I'll leave it up to you to close the issue.

That's fine. I develop a package that depends on it; I won't forget it's here.
