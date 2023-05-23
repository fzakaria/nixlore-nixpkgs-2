From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspended system wakes up immediately
Date: Tue, 23 May 2023 20:52:19 +0000
Message-ID: <228046.c1560109139@nixpkgs.nixlore.dev>
In-Reply-To: <228046@nixpkgs.nixlore.dev>
References: <228046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228046#issuecomment-1560109139
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated just yesteday and switched from `pkgs.linuxKernel.packages.linux_6_2` to `config.boot.zfs.package.latestCompatibleLinuxPackages` (apparently 6.2.16, now), and you are right! It now just works! :)
