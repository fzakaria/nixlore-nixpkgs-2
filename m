From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: make sure all GHCs are added to packages.json
Date: Wed, 22 Dec 2021 19:56:38 +0000
Message-ID: <151563.r838797023@nixpkgs.nixlore.dev>
In-Reply-To: <151563@nixpkgs.nixlore.dev>
References: <151563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151563#pullrequestreview-838797023
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works as expected.

The first recuresIntoAttrs is superflous though as every top-level attr in that attrset has it applied already.

I tried applying the same for `emacs.pkgs` but that didn't work for some reason. Any idea why?

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
