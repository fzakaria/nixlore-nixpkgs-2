From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval-config.nix: set nixpkgs.pkgs instead of _module.args.pkgs
Date: Sun, 08 Oct 2023 18:01:32 +0000
Message-ID: <259797.c1752118535@nixpkgs.nixlore.dev>
In-Reply-To: <259797@nixpkgs.nixlore.dev>
References: <259797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259797#issuecomment-1752118535
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on my system. Maybe we should deprecate that `pkgs` argument entirely and suggest setting `config.nixpkgs.pkgs` (possibly with a deprecation period during which a warning is shown).
