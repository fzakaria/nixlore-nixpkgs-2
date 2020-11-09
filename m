From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: fix `extra-sandbox-paths` warning
Date: Mon, 09 Nov 2020 14:11:35 +0000
Message-ID: <103137.c724037282@nixpkgs.nixlore.dev>
In-Reply-To: <103137@nixpkgs.nixlore.dev>
References: <103137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103137#issuecomment-724037282
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out there was a bug in the handling of this setting which is fixed now (https://github.com/NixOS/nix/commit/b87f84cf55b4ca666b31c511e2489789e3322da4).
