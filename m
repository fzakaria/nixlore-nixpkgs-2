From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {asusctl, nixos/asusd}: init
Date: Tue, 27 Sep 2022 17:38:19 +0000
Message-ID: <177940.c1259838585@nixpkgs.nixlore.dev>
In-Reply-To: <177940@nixpkgs.nixlore.dev>
References: <177940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177940#issuecomment-1259838585
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Zephyrus G14 (GA401QM) with exposed `asusctl`:
 - battery limit – works (and that's neat!)
 - keyboard modes and brightness – works
 - thermal profiles – works (at last, NixOS without fan liftoffs)
 - AniMe matrix – **broken** (returns error, [seemingly unsupported](https://gitlab.com/asus-linux/asusctl/-/issues/116))
 - BIOS settings – **broken** either (returns error)
 - graphics – `obsoleted by supergfxctl`
