From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 19:32:37 +0000
Message-ID: <254149.c1712585144@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#issuecomment-1712585144
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Is there a good reason we can't drop a Google Fonts API key in the repo?

We do have a [Chromium key](https://github.com/NixOS/nixpkgs/blob/27eedb56010219cd7f779e87b9a00c7504f76125/pkgs/applications/networking/browsers/chromium/common.nix#L357). It looks like @aszlig got permission for it [many years ago](https://github.com/NixOS/nixpkgs/commit/3c60e2ec39b11353779518e39a1d4aad13193b99). As mentioned in that commit, the public Google API TOS does forbid distributing API keys publicly (https://developers.google.com/terms: "Developer credentials may not be embedded in open source projects."), so a Fonts API key would similarly require special permission from Google. I'm not sure who you would reach out to now.
