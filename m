From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken package `spago`
Date: Sun, 03 Sep 2023 23:30:00 +0000
Message-ID: <253198.c1704434660@nixpkgs.nixlore.dev>
In-Reply-To: <253198@nixpkgs.nixlore.dev>
References: <253198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253198#issuecomment-1704434660
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will submit a PR to Spago that fixes the dependency on `fsnotify`.

It needs `NoDebounce`: https://hackage.haskell.org/package/fsnotify-0.3.0.1/docs/System-FSNotify.html#t:Debounce

`NoDebounce` has been removed from `fsnotify` 4: https://search.nixos.org/packages?channel=unstable&show=haskellPackages.fsnotify&from=0&size=50&sort=relevance&type=packages&query=fsnotify
