From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Re-enable the Systemd remote support
Date: Mon, 02 Nov 2020 18:25:14 +0000
Message-ID: <102244.c720645771@nixpkgs.nixlore.dev>
In-Reply-To: <102244@nixpkgs.nixlore.dev>
References: <102244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102244#issuecomment-720645771
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should target `release-20.09`, not `nixos-20.09`.

It kinda backports the commtis from https://github.com/NixOS/nixpkgs/pull/102448 - even though it's not a real cherry-pick, but a logical backport, can we add the `(cherry picked from commit xxx) to the commit mesages, and align the commit messages themselves, to better cross-link this?
