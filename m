From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/os-specific: stdenv.lib -> lib
Date: Sun, 17 Jan 2021 13:51:28 +0000
Message-ID: <109490.c761815809@nixpkgs.nixlore.dev>
In-Reply-To: <109490@nixpkgs.nixlore.dev>
References: <109490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109490#issuecomment-761815809
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, right.

There is another whitespace change in `pkgs/os-specific/darwin/apple-source-releases/text_cmds/default.nix` in `patchPhase`. Maybe that explains why there is no rebuild on linux, but there is on darwin.
