From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: apply @tildearrow's low latency patch
Date: Mon, 04 Jan 2021 20:49:11 +0000
Message-ID: <101041.c754210403@nixpkgs.nixlore.dev>
In-Reply-To: <101041@nixpkgs.nixlore.dev>
References: <101041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101041#issuecomment-754210403
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides my other comment, please add a NixOS option to override the kwin package chosen by the Plasma module.

@ttuegel I'm not the author, but I might give it a go (if the author doesn't mind, of course) since this PR seems to have stalled and I'm interested in learning more about NixOS. However, I'm having trouble figuring out the specifics (mostly naming).

I looked around a bit and `services.xserver.desktopManager.plasma5` seems like it might be a good place to put it, but I'm not sure what the option name should be. Some ideas are:
- `kwinPackage`
- `kwin.package`
- `kwin`

In general I'm not super familiar with NixOS yet, and so while I've looked a bit at other modules I still don't have a good sense of what would be most consistent/predictable.

Also, would `desktops/plasma-5/3rdparty/kwin` be a good place to put the `kwin-lowlatency` package?
