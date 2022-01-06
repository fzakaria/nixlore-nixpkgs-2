From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Thu, 06 Jan 2022 12:53:35 +0000
Message-ID: <146451.c1006565342@nixpkgs.nixlore.dev>
In-Reply-To: <146451@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#issuecomment-1006565342
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like builds are failing due to test timeouts on aarch64-linux: [log](https://hydra.nixos.org/build/163352241/nixlog/3), [failing jobs](https://hydra.nixos.org/eval/1736641)
