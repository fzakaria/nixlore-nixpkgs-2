From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nixos/headscale: Update openidconnect options to be in sync with package
Date: Mon, 27 Feb 2023 09:35:29 +0000
Message-ID: <215438.c1446001804@nixpkgs.nixlore.dev>
In-Reply-To: <215438@nixpkgs.nixlore.dev>
References: <215438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215438#issuecomment-1446001804
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, great to add the ones I've missed earlier.

The module went through a large rewrite in https://github.com/NixOS/nixpkgs/commit/571780384a4327b5af15c411b23e318be5cfc9f0 which makes the config format conform with RFC0042, These options are still missing on master, so would be great to get them in there: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/headscale.nix#L276-L313.

As for 22.11, I am not actually sure what the process is to get it backported, maybe we should start with getting these into master, then look at the backporting?
