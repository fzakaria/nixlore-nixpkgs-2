From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.warpinator: fix updateScript
Date: Sat, 10 Sep 2022 15:03:13 +0000
Message-ID: <190264.c1242747766@nixpkgs.nixlore.dev>
In-Reply-To: <190264@nixpkgs.nixlore.dev>
References: <190264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190264#issuecomment-1242747766
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by `nix-shell maintainers/scripts/update.nix --argstr package cinnamon.warpinator` and checked all upstream tags.


This should be the only package that actually *requires* a update script under the cinnamon scope at this point, most cinnamon.* packages don't have update script and r-ryantm *should* handle the update correctly with data from repology (Though I don't really rely on r-ryantm or update script to do updates so I don't really care).
