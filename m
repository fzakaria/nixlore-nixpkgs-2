From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Sat, 06 Jun 2020 17:42:33 +0000
Message-ID: <89632.c640094842@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640094842
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the pulseaudio one, I wanted to move it to generated too see #78565 but didn't have the time: you would need to remove it from lua-packages.nix too cc @doronbehar

I don't care if my pulseaudio will move from one place to another, as long as I'm pinged to test something that's supposed to work. @teto I think the issue I wrote about [here](https://github.com/NixOS/nixpkgs/pull/78565#discussion_r377194300) is orthogonal to https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636327670 - `luaPackages.pulseaudio` can't be compiled with overriding `makeFlags` I think and `buildLuarocksPackage` doesn't support these.
