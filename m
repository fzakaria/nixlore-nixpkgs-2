From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Fri, 02 Sep 2022 12:28:40 +0000
Message-ID: <119132.c1235442544@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1235442544
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius @SuperSandro2000 Thank you for your interest in the PR. The current blockers are

- The change in `pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix` which is a dirty hack and causes other packages using yarn2nix to break currently. See also https://github.com/NixOS/nixpkgs/pull/119132#discussion_r794741330
- The change in `pkgs/development/beam-modules/build-mix.nix`. I forgot why it was necessary, but it probably should be solved in a better way to not change existing packages using `mixRelease`.

Besides that (and the outstanding questions ofc) I know of no more problems with this. There are people who are already using this in production.
