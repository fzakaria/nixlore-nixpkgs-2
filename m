From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Sat, 29 Jan 2022 16:52:46 +0000
Message-ID: <157046.r866985717@nixpkgs.nixlore.dev>
In-Reply-To: <157046@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#pullrequestreview-866985717
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks pretty good now apart from a couple things that look like typos :) also has to be added to `nixos/modules/module-list.nix` to be importated automatically.

as for `DynamicUser`: since this module uses a group to allow access to the daemon process that probably isn't possible. with `DynamicUser` you can't set the service to use a pre-existing group, so any access except by root would be blocked.
