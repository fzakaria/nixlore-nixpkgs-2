From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Iosevka: missing webfonts
Date: Mon, 08 Aug 2022 09:19:15 +0000
Message-ID: <182465.c1207875484@nixpkgs.nixlore.dev>
In-Reply-To: <182465@nixpkgs.nixlore.dev>
References: <182465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182465#issuecomment-1207875484
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why it would hurt to add the choice with a sensible default.

Oh, I don't disagree. TTF is likely a best default. I would only be wary of building WOFF2 for user's desktop systems too. I believe some of the fonts in Nixpkgs *do* build at multiple types which wastes quite a bit of space on the machine.
