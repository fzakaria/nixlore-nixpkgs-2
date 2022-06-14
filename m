From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Tue, 14 Jun 2022 22:03:34 +0000
Message-ID: <173794.c1155754900@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#issuecomment-1155754900
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a segfault trying to open `systemsettings kcm_networkmanagement`. Can anybody confirm?

Nevermind - this was easily fixed with a `rm -rf ~/.cache/systemsettings` (got that hint from https://github.com/NixOS/nixpkgs/issues/125545)
