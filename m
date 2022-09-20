From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Tue, 20 Sep 2022 08:30:10 +0000
Message-ID: <192041.c1252017166@nixpkgs.nixlore.dev>
In-Reply-To: <192041@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#issuecomment-1252017166
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! This is looking great :)

Few things: 

* You should set `passthru.updateScript` so that this can be automatically updated.
* Should also make sure that the updater runs from the [maintainer script](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix). It has a bit of trouble when the updater isn't meant to be used from nixpkgs root IIRC.
* Maybe this could automatically write a commit message, if its not too much trouble? That's not a blocker for this PR, just something I think would be nice since comparing all versions by hand seems a bit tedious.
