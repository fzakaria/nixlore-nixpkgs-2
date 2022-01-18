From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: 2022.1.14-trento-4 -> 2022.2.14-trento
Date: Tue, 18 Jan 2022 01:14:41 +0000
Message-ID: <155130.c1014988134@nixpkgs.nixlore.dev>
In-Reply-To: <155130@nixpkgs.nixlore.dev>
References: <155130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155130#issuecomment-1014988134
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @psydvl I can confirm this is running. But maybe you could add some more information in your commit why you changed the stuff beside the version upgrade.

`wineWowPackages` deleted, because it's not necessary dependency and by default bottles use `caffe` wine runner

`libunwind` added to steam-run because program default wine runner (`caffe-6.23`) require it and I think this is a better way to add it
More information about my investigation about it here https://github.com/bottlesdevs/Bottles/issues/922

Should I add this information somehow to `default.nix`?
