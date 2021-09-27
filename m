From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 27 Sep 2021 20:22:58 +0000
Message-ID: <107323.c928241942@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-928241942
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I would be interested in a general mechanism to handle secrets in NixOS.

I already have worked on a minimal [module](https://maxwell.ydns.eu/git/rnhmjoj/maxwell/src/branch/master/custom/modules/secrets-store.nix) that's similar to `deployments.keys` but uses a stable state directory (not `/run/keys`) and sets up the secrets with an activation script. Having something in `nixos-rebuild` to deploy the secrets (step that I'm currently doing by mounting a directory over sshfs) would nicely complete it.
