From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Fri, 11 Dec 2020 11:43:58 +0000
Message-ID: <105896.c743147006@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#issuecomment-743147006
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS doesn't come preinstalled with ssh-copy-id so people install it through package managers.  For what it's worth, it ranks 271 on the list of popular packages in Homebrew so it's a somewhat popular package on macOS [1].

On the other hand, for the alias approach to work, the nix profile path would have to come after `/usr/bin` which I believe is uncommon as it's not the default. I think it's best if people could install ssh-copy-id directly.

[1]: https://formulae.brew.sh/analytics/install-on-request/365d/
