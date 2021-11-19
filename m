From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.m3u8: bump and fix build on Hydra (x86_64-darwin)
Date: Fri, 19 Nov 2021 23:03:26 +0000
Message-ID: <146667.c974528247@nixpkgs.nixlore.dev>
In-Reply-To: <146667@nixpkgs.nixlore.dev>
References: <146667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146667#issuecomment-974528247
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am confused now, I created this to fix this failed build https://hydra.nixos.org/build/157643942, where the `/tmp` directory is not writable, but now that I checked the previous builds, it was working a few weeks ago: https://hydra.nixos.org/build/157042319.
> 
> Am I fixing a sporadic error due to an invalid Hydra configuration?

If it is just failing on macOS it may as well be something transient.

However, I still quite like the clean-up. Maybe we could remove the Hydra fixes and merge this as-is?
