From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: include dosbox-pure core
Date: Thu, 27 Jul 2023 09:09:54 +0000
Message-ID: <245636.c1653211887@nixpkgs.nixlore.dev>
In-Reply-To: <245636@nixpkgs.nixlore.dev>
References: <245636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245636#issuecomment-1653211887
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even though the libretro github organization has a fork of dosbox-pure (as [libretro/dosbox-pure](https://github.com/libretro/dosbox-pure)) I decided to define the source as the upstream author, since this mirrors how the PPSSPP core is handled (it fetches from hrygard/ppsspp instead of libretro/ppsspp). Is this okay?

It looks like this fork was abandoned, this is normal in libretro. They start with a fork and then if upstream adopts libretro themselves they end up abandoning the fork.

> I wasn't sure exactly how often or when the core hashes are updated, so I decided to pin the current version on the last commit before the last hash refresh happened (which seemed to be around mid-march?). Future updates to the hashes can then pull in the latest changes of this core. Hopefully that makes sense?

They generally happen at each update of RetroArch, but the last update was a long time ago since RetroArch didn't release a new version in a while.

Your approach looks totally valid.
