From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 18:45:32 +0000
Message-ID: <142171.c959820659@nixpkgs.nixlore.dev>
In-Reply-To: <142171@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-959820659
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is more something for a local overlay and does not need to be included in nixpkgs.

Maybe. But I also think that `picom-next` has many features that some people wanted and it seems that the next stable release will still take sometime to happen. We can always add an alias `picom-next = picom` once the stable release happens.

See also: https://github.com/NixOS/nixpkgs/pull/142171#issuecomment-946837071

> Also this should be in an extra file rather than in top-level.

Any technical reason for this considering that there shouldn't be any differences in the derivation itself and also there are other examples of `overrideAtrrs` inside `all-packages.nix` :thinking: ?
