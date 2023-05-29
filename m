From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qudida: init at 0.0.4
Date: Mon, 29 May 2023 05:41:13 +0000
Message-ID: <196764.c1566581242@nixpkgs.nixlore.dev>
In-Reply-To: <196764@nixpkgs.nixlore.dev>
References: <196764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196764#issuecomment-1566581242
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello :wave: 

Yeah, at that time build of qudida was broken because of bug of opencv pkg in nixpkgs, which I eventually fixed in https://github.com/NixOS/nixpkgs/pull/208351 . However, I haven't found time to return to upstreaming required packages into nixpkgs after that, concentrating more on keeping updating necessary packages in my flake.
I don't think I will be able to return to that in a near future, so I probably close this PR.
If you want to run Stable Diffusion in NixOS, you can use either [my flake](https://github.com/gbtb/nix-stable-diffusion) or https://github.com/nixified-ai/flake
