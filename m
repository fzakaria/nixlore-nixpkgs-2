From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] noto-fonts-emoji: Package both color and monochrome variants
Date: Sat, 09 Sep 2023 18:15:51 +0000
Message-ID: <254149.c1712570121@nixpkgs.nixlore.dev>
In-Reply-To: <254149@nixpkgs.nixlore.dev>
References: <254149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254149#issuecomment-1712570121
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's kind of annoying we cannot set `passthru.updateScript` to `./noto-emoji.py` as things stand.  Is there a good reason we *can't* drop a Google Fonts API key in the repo?

Google's [own documentation](https://developers.google.com/fonts/docs/developer_api) has an “API Explorer” which does exactly that: some API key is passed to browser-side JS code, though that specific key is bound to the right `Referer` (which wouldn't stop anyone from using it outside browsers)
