From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Fri, 16 Aug 2024 01:44:24 +0000
Message-ID: <251598.c2292579127@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2292579127
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wasn't expecting you to have so many issues. I've had luck in the past adding a post-service [oneshot on incus](https://github.com/NixOS/nixpkgs/blob/0da03f4801250961bc42d177711efaa4b79cec3e/nixos/modules/virtualisation/incus.nix#L395-L411). While that one is simpler since it runs as root, [the tests](https://github.com/NixOS/nixpkgs/blob/0da03f4801250961bc42d177711efaa4b79cec3e/nixos/tests/lxd/preseed.nix) haven't shown me any issues with it not working as expected.

If you want to pull it back to an ExecStartPost, go ahead and do so and we can just move forward.

Thanks!
