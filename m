From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: switch to tmpDir during rebuilds
Date: Fri, 10 Dec 2021 14:27:03 +0000
Message-ID: <150065.c991017757@nixpkgs.nixlore.dev>
In-Reply-To: <150065@nixpkgs.nixlore.dev>
References: <150065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150065#issuecomment-991017757
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would pushd and popd be better here?

The issue of `pushd` and `popd` is that since this script is long another directory change could break the expectations (and ends up in an unrelated directory). This is why I decided to use `cd` instead.
