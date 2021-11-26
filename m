From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.16.13 -> 3.16.14
Date: Fri, 26 Nov 2021 20:08:20 +0000
Message-ID: <147262.c980389510@nixpkgs.nixlore.dev>
In-Reply-To: <147262@nixpkgs.nixlore.dev>
References: <147262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147262#issuecomment-980389510
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see your point here about the ease of backporting changes to LTS releases. Still there are the unstable channels that always benefit of having the newest version. Also NixOS somewhat has a reputation for always having the newest package version available (see e.g. Newest metric on [repology](https://repology.org/repositories/statistics/nonunique)).

Do I understand it right that you would be in favor of maintaining both LTS and latest qgis? If yes, I'd propose to name them `qgis-lts` and `qgis`, as that seems to be a common scheme in Nixpkgs.
