From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: Ensure continued availability of daemon socket
Date: Fri, 25 Feb 2022 13:37:36 +0000
Message-ID: <161059.c1050861001@nixpkgs.nixlore.dev>
In-Reply-To: <161059@nixpkgs.nixlore.dev>
References: <161059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161059#issuecomment-1050861001
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you confirm that the issue is also resolved by #161838?
Both PRs solve the same issue in different ways and are not conflicting with each other.
#161838 is preferrable IMO because it fixes the root cause of the problem for all services instead of just for `nix-daemon.service`
