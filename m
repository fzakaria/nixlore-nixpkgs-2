From: "generic-github-user" <generic-github-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using ZFS on desktop with stock kernel is bad experience
Date: Fri, 19 Jan 2024 13:18:31 +0000
Message-ID: <169457.c1900413709@nixpkgs.nixlore.dev>
In-Reply-To: <169457@nixpkgs.nixlore.dev>
References: <169457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169457#issuecomment-1900413709
X-GitHub-Login: generic-github-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue -- though (as far as I can tell) not only with Atuin, also Firefox, Konsole, KDE Plasma, etc... for reference, I have compression, deduplication, and encryption all disabled. Neither setting `autotrim=on` nor adding `boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;` to my configuration seems to have made any difference. I would be happy to create a new dataset with `sync=disabled` for specific applications if I could isolate them, but it seems at this point that the issue is system-wide.
