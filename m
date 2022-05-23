From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.NumberPhone: init at 3.8004
Date: Mon, 23 May 2022 19:30:56 +0000
Message-ID: <173741.c1135060675@nixpkgs.nixlore.dev>
In-Reply-To: <173741@nixpkgs.nixlore.dev>
References: <173741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173741#issuecomment-1135060675
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks systems with `config.allowAliases = false`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/perl-packages.nix#L25613 and blocks the unstable-small channel
