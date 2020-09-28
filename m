From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Mon, 28 Sep 2020 23:33:29 +0000
Message-ID: <95831.c700337377@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-700337377
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I think the `rstudio-server` build could be refactored into the same nix file as the `rstudio` build, adding an argument to toggle between the two.

If `rstudio-server` used mkDerivation, I would say use `passthru.unwrapped` to allow a reference to the underlying package, but I'm not sure if `runCommand` filters those attrs
