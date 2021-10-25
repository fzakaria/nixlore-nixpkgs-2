From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: simplify config guards
Date: Mon, 25 Oct 2021 07:47:58 +0000
Message-ID: <133220.c950622254@nixpkgs.nixlore.dev>
In-Reply-To: <133220@nixpkgs.nixlore.dev>
References: <133220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133220#issuecomment-950622254
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the pr that originally introduced the snippet of code: https://github.com/NixOS/nixpkgs/pull/24314
I grepped through `nixpkgs` and found no additional occurrences of `__fish_nixos_interactive_config_sourced`, `__fish_nixos_login_config_sourced` or `__fish_nixos_general_config_sourced`, so it appears that these are not set outside of this single file and this change should fine.
