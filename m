From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sun, 10 Sep 2023 01:43:13 +0000
Message-ID: <254149.c1712681339@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#issuecomment-1712681339
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do have a [Chromium key](https://github.com/NixOS/nixpkgs/blob/27eedb56010219cd7f779e87b9a00c7504f76125/pkgs/applications/networking/browsers/chromium/common.nix#L357). It looks like @aszlig got permission for it [many years ago](https://github.com/NixOS/nixpkgs/commit/3c60e2ec39b11353779518e39a1d4aad13193b99). As mentioned in that commit, the public Google API TOS does forbid distributing API keys publicly (https://developers.google.com/terms: "Developer credentials may not be embedded in open source projects."), so a Fonts API key would similarly require special permission from Google. I'm not sure who you would reach out to now.

Good luck... we're currently running into quota limits for these mentioned API keys (they're also used in [Firefox](https://github.com/NixOS/nixpkgs/blob/f49b186df24d55d8d16040a1c8b90a14ede76eb2/pkgs/applications/networking/browsers/firefox/common.nix#L354-L356) btw.) and so far we were unable to reach anyone from Google who's in charge of these after multiple attempts. If you do for some reason find the right contact at Google, please let us know (cc: @mweinelt). The person mentioned in that referenced commit no longer works there.
