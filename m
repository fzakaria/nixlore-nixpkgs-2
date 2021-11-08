From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.4.9 -> 1.4.11
Date: Mon, 08 Nov 2021 19:56:26 +0000
Message-ID: <144673.c963519974@nixpkgs.nixlore.dev>
In-Reply-To: <144673@nixpkgs.nixlore.dev>
References: <144673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144673#issuecomment-963519974
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested it on nixos and macos (with home-manager)

On nixos, everything works fine.

On mac I get an error when building:
```
post-installation fixup
strip is /nix/store/5j78r51lhl6pwfjxd2cz25p40xcnnywn-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/cd9p7062v4giqjj78828wvx3dmm89f04-bloop-coursier-1.4.11
/nix/store/cd9p7062v4giqjj78828wvx3dmm89f04-bloop-coursier-1.4.11/bloop: interpreter directive changed from "#!/usr/bin/env sh" to "/nix/store/vm564n0g8k6pkiwqb31x1dw1y02h2mak-bash-5.1-p8/bin/sh"
error: path '/nix/store/cd9p7062v4giqjj78828wvx3dmm89f04-bloop-coursier-1.4.11' is not valid
```

I'm unclear if it is specific to my setup or not, I'll try to investigate more tomorrow.
