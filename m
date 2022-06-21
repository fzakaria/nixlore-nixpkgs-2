From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: 4.1.0 -> 4.3.0
Date: Tue, 21 Jun 2022 21:34:44 +0000
Message-ID: <163183.c1162391059@nixpkgs.nixlore.dev>
In-Reply-To: <163183@nixpkgs.nixlore.dev>
References: <163183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163183#issuecomment-1162391059
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the patch on 4.1.0 and I approve. I wonder how without this patch package in nixpkgs compile 🤔.

Seem like it was added in many package: https://github.com/NixOS/nixpkgs/blob/bd675911745ff79846431e93d37cb82c70d3686e/pkgs/applications/audio/rhvoice/honor_nix_environment.patch#L26
https://github.com/NixOS/nixpkgs/blob/bd675911745ff79846431e93d37cb82c70d3686e/pkgs/servers/nosql/mongodb/mongodb.nix#L72
https://github.com/NixOS/nixpkgs/blob/6a353f219c1f58ccd95e1cfa51a211da722de77b/pkgs/applications/graphics/fluxus/fix-build.patch#L9

so I vote am in favor of this but maybe in another PR because it seem we can clean all packages that use SCons.
