From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.streamLayeredImage: add fakeRootCommands option
Date: Wed, 07 Apr 2021 09:42:24 +0000
Message-ID: <116749.c814772121@nixpkgs.nixlore.dev>
In-Reply-To: <116749@nixpkgs.nixlore.dev>
References: <116749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116749#issuecomment-814772121
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you add a test case?
> The test script is in `nixos/tests/docker-tools.nix` and you can add a new image in `pkgs/build-support/docker/examples.nix`.
> After that, your PR should be good for merging.

I added a test that ensures fakeRootCommands has run and set owner of the file to 1000. What do you think?
