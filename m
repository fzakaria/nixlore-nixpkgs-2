From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: Add alias `wormhole-rs`
Date: Mon, 30 May 2022 23:44:30 +0000
Message-ID: <175535.c1141542981@nixpkgs.nixlore.dev>
In-Reply-To: <175535@nixpkgs.nixlore.dev>
References: <175535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175535#issuecomment-1141542981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aliases.nix is a deprecation list. The added alias should be converted to a throw in the next release and in the one after that be removed. To make things better discoverable please use description/longDescription.
