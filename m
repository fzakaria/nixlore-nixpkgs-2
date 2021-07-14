From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plausible: Fix shell scripting errors, runtime fixes
Date: Wed, 14 Jul 2021 03:37:03 +0000
Message-ID: <130062.c879559948@nixpkgs.nixlore.dev>
In-Reply-To: <130062@nixpkgs.nixlore.dev>
References: <130062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130062#issuecomment-879559948
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 @happysalada I pushed 2 more commits, one that fixes that the patch introduced in https://github.com/NixOS/nixpkgs/pull/124055/files#diff-17ac0fd74e68fbbd03f80f2621d691d3f120a776537bae768bc2206de9559063R31 completely breaks Plausible because it's incompatible with the version of `ecto_sql` that `plausible` pins in its lockfile.
