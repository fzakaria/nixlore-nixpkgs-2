From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild for nixos-21.11: `boot.kernel.sysctl.net.core.rmem_max` is defined multiple times
Date: Sat, 25 Dec 2021 08:45:44 +0000
Message-ID: <151512.c1000993030@nixpkgs.nixlore.dev>
In-Reply-To: <151512@nixpkgs.nixlore.dev>
References: <151512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151512#issuecomment-1000993030
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drperceptron, both `ipfs` and `transmission` are already using a `mkDefault` so I don't see what can be done, for me the user has a choice to make in this case and set `boot.kernel.sysctl."net.core.rmem_max"` to his/her liking.
