From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wstunnel: init
Date: Mon, 03 Apr 2023 23:43:41 +0000
Message-ID: <218545.r1369938990@nixpkgs.nixlore.dev>
In-Reply-To: <218545@nixpkgs.nixlore.dev>
References: <218545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218545#pullrequestreview-1369938990
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good now :) although just for consistency with other modules it might be nice to add a module-level enable option (and maybe client/server level individual enable options too). that way we can keep the usual pattern of `thing.enable = false` to disable stuff instead of having to `thing = mkForce {}`, which is a lot less discoverable.
