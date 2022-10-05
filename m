From: "DanielSiepmann" <DanielSiepmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Wed, 05 Oct 2022 05:53:20 +0000
Message-ID: <193903.c1267974653@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1267974653
X-GitHub-Login: DanielSiepmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also one of the people affected by this change. I didn't commented earlier as the discussion already seemed productive and the fix seemed easy.

I now comment as you want to fix in a less stressful context and it looks like you wanna understand the situation of the people.
Here is my comment with the fixes, where you can see my old setup as well: https://gitea.daniel-siepmann.de/danielsiepmann/nixpkgs/commit/1ea75ea1e4ca13b138d14fe9ef329c8e9b274b9b
I'm using nix unstable with home-manager on an Ubuntu host.

I no longer know how I ended up in that setup, but I guess I followed the docs as mentioned in an earlier comment.

Some Plugins are missing in nixpkgs (maybe I should contribute?). Others are pinned to an older version as I don't like newer changes.

I hope this context helps a bit.
