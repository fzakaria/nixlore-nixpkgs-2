From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize-sops: rename exec plugin to ksops
Date: Sun, 05 Feb 2023 17:11:21 +0000
Message-ID: <175539.c1418170249@nixpkgs.nixlore.dev>
In-Reply-To: <175539@nixpkgs.nixlore.dev>
References: <175539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175539#issuecomment-1418170249
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested here and it should probably work.

Not sure what you are trying to do here, that would break kustomize. An example of the correct way to use this package in a nix-shell can be found here: https://github.com/starcraft66/infrastructure/blob/master/flake.nix#L44-L54
