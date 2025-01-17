From: "sigboe" <sigboe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 17 Jan 2025 16:49:33 +0000
Message-ID: <225743.c2598774257@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2598774257
X-GitHub-Login: sigboe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae 
> Right (I didn’t see when I first read the blogpost, and I don’t have the skills to understand the bugtracker discussions :) ). But as far as I am concerned (contrary to [@guibou](https://github.com/guibou) above) it used to work perfectly for a few months, so for me it was more a regression than a "work in progress" :) .

I am almost confident that the difference is using the out of tree driver vs the upstreamed driver which is not working as well as the out of tree version yet.

Alternatively, it might be using the out of tree driver with an older vs a newer kernel. Or a version change of icamersrc or possibly other things. 

For me it broke when updating to Nixos 24.11, I have yet to figure out of this switches to the upstreamed driver, as I've never gotten the upstreamed driver to work on arch linux, due to the glue logic on my laptop not being supported yet.

I've worked on Arch Linux PKGBUILD files for the out of tree driver, and it worked quite well with some caveats if there were no incompatibility issues with the versions of all the programs needed. (kernel, icamerasrc, driver, libcam etc)
