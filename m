From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Wed, 18 Nov 2020 17:30:23 +0000
Message-ID: <98197.c729833136@nixpkgs.nixlore.dev>
In-Reply-To: <98197@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#issuecomment-729833136
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at the number of allocations in https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nix-env.qa.allocations and suspect that the use `pkgs.extend` bumped the evaluation size of 133MB.

I left a comment on the commit itself as well but probably more people should look into it.
