From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: options-docbook fails because of nextcloud18
Date: Sat, 13 Mar 2021 17:18:15 +0000
Message-ID: <116159.c798653208@nixpkgs.nixlore.dev>
In-Reply-To: <116159@nixpkgs.nixlore.dev>
References: <116159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116159#issuecomment-798653208
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, on `master` the `nextcloud18`-package isn't even listed in `relatedPackages`, so I guess we can rule this out. I played a little bit around, but couldn't even reproduce the issue. To proceed, it would be awesome to get a minimal way to reproduce this, so ideally:

* A `nixpkgs` (e.g. from `nixos-version`) rev to use and an expression that I can evaluate with `nixos-build-vms(8)`.
* A `nixpkgs` rev and a minimal `configuration.nix` I can evaluate to observe the issue.

Thanks!
