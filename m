From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Wed, 19 Jul 2023 12:17:02 +0000
Message-ID: <241762.c1641978612@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#issuecomment-1641978612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because I believe that Nix cares about build time closure of its dependencies. Please correct me if I am mistaken.

Also runtime closure, see https://github.com/NixOS/nix/issues/8648 . We don't need to add 200MB of extra dependencies to nix which aren't really needed and also other distros do this split.
