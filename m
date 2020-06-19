From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: 1.6.9 -> 1.7.0
Date: Fri, 19 Jun 2020 20:59:06 +0000
Message-ID: <91101.c646858325@nixpkgs.nixlore.dev>
In-Reply-To: <91101@nixpkgs.nixlore.dev>
References: <91101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91101#issuecomment-646858325
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`

Please tick that step in the future (either PR author or reviewer), at least as long as the number of rebuilds is reasonable. Its the best indicator that we're not breaking things :)

In this case there was only one rebuild, maybe you knew that. Still easier to review when the checkmark is set.

Thanks!
