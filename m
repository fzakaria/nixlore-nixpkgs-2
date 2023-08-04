From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dhcpd: remove
Date: Fri, 04 Aug 2023 06:56:00 +0000
Message-ID: <224635.c1665104511@nixpkgs.nixlore.dev>
In-Reply-To: <224635@nixpkgs.nixlore.dev>
References: <224635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224635#issuecomment-1665104511
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-errors which says some networking test no longer evals, probably there are some leftovers in https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/networking.nix? (I wonder if this will [block](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents) the channel) :thinking:
