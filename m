From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't launch anymore: libGL errors
Date: Sat, 23 Oct 2021 19:37:38 +0000
Message-ID: <130861.c950202535@nixpkgs.nixlore.dev>
In-Reply-To: <130861@nixpkgs.nixlore.dev>
References: <130861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130861#issuecomment-950202535
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this issue by using `program.steam.enable = true;` in my `configuration.nix` instead of having `steam` as a home/system package.
