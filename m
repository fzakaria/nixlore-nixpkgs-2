From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Wed, 27 Sep 2023 21:38:20 +0000
Message-ID: <256884.c1738112270@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1738112270
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See https://github.com/NixOS/nixpkgs/pull/107431/files for example

Thanks @uri-canva. So `fetchurl`'s [`postFetch`](https://github.com/NixOS/nixpkgs/blob/5266b96d2ea595b56d9fb18f272ced93ceaac313/pkgs/build-support/fetchurl/default.nix#L83-L85) is the workaround.

@clkamp, have a look if this fixes the Darwin ofborg CI, then we're good to merge.
