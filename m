From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Thu, 27 Jul 2023 01:33:23 +0000
Message-ID: <245440.c1652784268@nixpkgs.nixlore.dev>
In-Reply-To: <245440@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#issuecomment-1652784268
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After discussing this upstream on https://github.com/sdispater/tomlkit/issues/305, it turns out that `poetry-core` should not depend on `tomlkit`. `poetry-core` has no dependencies on other libraries and should be used to build `tomlkit` instead of `poetry`.

I've updated this PR accordingly.
