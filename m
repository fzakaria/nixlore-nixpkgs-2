From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Tue, 28 Sep 2021 13:29:11 +0000
Message-ID: <107323.c929211051@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-929211051
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOps' approach of using systemd units to indicate the availability of secrets provides more flexibility

I opted for an activation script because I wanted to use the module for user passwords, which are loaded during activation by the `users` script. How does NixOps work in this regard? I suppose you could set up the secrets in stage 1, but I'm not sure how a `nixos-rebuild switch` would work.
