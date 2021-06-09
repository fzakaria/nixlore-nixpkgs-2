From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] symfony-cli: init at 4.25.2
Date: Wed, 09 Jun 2021 13:17:46 +0000
Message-ID: <126356.c857686331@nixpkgs.nixlore.dev>
In-Reply-To: <126356@nixpkgs.nixlore.dev>
References: <126356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126356#issuecomment-857686331
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have built the CLI locally and it seems to work (don't have a Symfony Cloud Account so cannot test that portion). Tested a local symfony application with `symfony server:start` - it did pickup the php executable from my PATH and ran the application fine.

##### Reviewed points

- [x] package build on x86_64-linux
- [x] executables tested on x86_64-linux

##### Possible improvements

- [x] `meta.maintainers` is set - if you want you can add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix in a separate commit and add `maintainers = with maintainers; [ drupol ];` to the `meta` attribute.
- Should the EULA be linked somewhere? (https://symfony.com/legal/cli-eula)

##### Comments

- the commit title should be in the format "(pkg-name | nixos/<module>): (from -> to | init at version | refactor | etc)" so "symfony-cli: init at 4.25.2"
