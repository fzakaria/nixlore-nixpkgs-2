From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for Nvidia Bluefield 2 SmartNIC/DPU as compilation target
Date: Fri, 14 Jul 2023 20:02:09 +0000
Message-ID: <243435.r1530928556@nixpkgs.nixlore.dev>
In-Reply-To: <243435@nixpkgs.nixlore.dev>
References: <243435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243435#pullrequestreview-1530928556
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> So, in an ideal world, we have been discussing plans to kill a subset of those files or declarations and move them to https://github.com/NixOS/nixos-hardware.

Yeah, I agree.  `lib/systems/examples.nix` is turning into a total mess.  But until we have a plan for cleaning it up I don't want to take a :hankey:  all over @thillux's PR.

LGTM.  I assume you're actually referencing `lib.systems.bluefield2` somewhere (possibly out-of-tree) and not just adding this for advertising value.

Reviewed-by: ghost <ghost@users.noreply.github.com>
