From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: unstable-2022-08-23 -> 0.2.0
Date: Sun, 25 Dec 2022 05:56:56 +0000
Message-ID: <207094.r1229707706@nixpkgs.nixlore.dev>
In-Reply-To: <207094@nixpkgs.nixlore.dev>
References: <207094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207094#pullrequestreview-1229707706
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. In general, this package seems... weird. If I as a user saw this package on https://search.nixos.org, and I built it to see that the resulting folder was empty... that just seems very bad UX wise. Perhaps we could improve this by just stuffing all the cursors into a single derivation -- is there any strong argument for separating them as done currently? I wouldn't say that cursors are too big, but maybe I'm wrong.
2. In the future, please use a separate branch for each of your PRs, instead of basing all of your changes off of your fork's `master` branch. This makes things easier for everyone.
