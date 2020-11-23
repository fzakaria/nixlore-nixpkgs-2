From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: add elm-graphql and elm-review
Date: Mon, 23 Nov 2020 23:52:04 +0000
Message-ID: <104709.r536934920@nixpkgs.nixlore.dev>
In-Reply-To: <104709@nixpkgs.nixlore.dev>
References: <104709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104709#pullrequestreview-536934920
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please fix `elm-review`

```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jon/.cache/nixpkgs-review/pr-104709/build.nix
builder for '/nix/store/i332wx2jskb78m01g9k8lrj8ykd8fyrw-node_elm-review-2.3.3.drv' failed with exit code 1; last 10 log lines:
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: xo@^0.33.0 (node_modules/xo):
  npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/xo failed: cache mode is 'only-if-cached' but no cached response available.

  up to date in 0.73s

  19 packages are looking for funding
    run `npm fund` for details

  linking elmi-to-json
  ln: failed to create symbolic link 'node_modules/elmi-to-json/bin/elmi-to-json': No such file or directory
cannot build derivation '/nix/store/p71p98n0qf5qszjmdfp286i3s1rfswp1-env.drv': 1 dependencies couldn't be built
[36 built (1 failed), 3 copied (294.7 MiB), 36.9 MiB DL]
error: build of '/nix/store/p71p98n0qf5qszjmdfp286i3s1rfswp1-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/104709
1 package failed to build:
elmPackages.elm-review
```
