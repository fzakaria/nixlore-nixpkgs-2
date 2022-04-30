From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Sat, 30 Apr 2022 14:23:05 +0000
Message-ID: <161115.c1113997146@nixpkgs.nixlore.dev>
In-Reply-To: <161115@nixpkgs.nixlore.dev>
References: <161115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161115#issuecomment-1113997146
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get arch-install-scripts fully functional on a [NixOS live image](https://github.com/SamLukeYes/my-livecd), and I have to set `hardeningDisable = ["all"]` in pacman to get `pacstrap` working, or I'll get an error like this:
![来自 2022-04-27 17-44-06 的截图](https://user-images.githubusercontent.com/12882091/166109047-7eb5d331-68f9-4a3e-aaae-3ee920c99369.png)

Not sure what hardening flags are exactly required to be disabled.
