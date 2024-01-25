From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Thu, 25 Jan 2024 19:25:29 +0000
Message-ID: <258680.c1910842147@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1910842147
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Committing to reverting, since we did not have much of any test coverage of network-manager (!!!!!) and thus didn't catch the regression https://github.com/NixOS/nixpkgs/issues/71151

This is evidence that we need to do another revision of this.
