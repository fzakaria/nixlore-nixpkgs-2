From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ssm-agent
Date: Tue, 01 Jul 2025 13:57:22 +0000
Message-ID: <221717.c3024140312@nixpkgs.nixlore.dev>
In-Reply-To: <221717@nixpkgs.nixlore.dev>
References: <221717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221717#issuecomment-3024140312
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now defaults to amazon-ssm-agent without overriding and it builds on hydra implies(?) it works as it should. 

https://github.com/NixOS/nixpkgs/blob/78b1214c25f57e9161790d6bf9e117e82dfc2f77/nixos/modules/services/misc/amazon-ssm-agent.nix#L46
https://hydra.nixos.org/build/300301169
