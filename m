From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] media-types: init at 10.1.0
Date: Sun, 18 Dec 2022 10:55:44 +0000
Message-ID: <203433.r1221994185@nixpkgs.nixlore.dev>
In-Reply-To: <203433@nixpkgs.nixlore.dev>
References: <203433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203433#pullrequestreview-1221994185
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~Do we actually need this package? Isn't `mailcap` good enough?~ Just saw the discussion in https://github.com/NixOS/nixpkgs/pull/188537. Still not sure whether we should include this or not.

> In nginx mime-types added missing types specified in the recommended nginx settings - [h5bp/server-configs-nginx](https://github.com/h5bp/server-configs-nginx)

I don't understand this, what are you pointing to exactly? The `mime.types` file in that repository is only ~100 lines and I don't see Debian's media-types mentioned anywhere.
