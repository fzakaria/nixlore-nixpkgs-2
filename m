From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.5.4 -> 4.6.0, add aarch64 support
Date: Sat, 18 Jun 2022 18:14:04 +0000
Message-ID: <176476.r1011440417@nixpkgs.nixlore.dev>
In-Reply-To: <176476@nixpkgs.nixlore.dev>
References: <176476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176476#pullrequestreview-1011440417
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Only thing missing, as the desktop file is not being generated with the result. Other than that, the package works well and everything looks good.

Also, this is optional, but as you are adding a new platform (aarch64), I think it would be better to consider adding yourself to the maintainers in case there is an issue. If you want to do it, just throw a commit to add yourself as a maintainer by editing the maintainers file first, then add yourself below to the list of maintainers of the package.
