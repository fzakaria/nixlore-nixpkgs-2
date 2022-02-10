From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-03
Date: Thu, 10 Feb 2022 23:18:51 +0000
Message-ID: <158080.c1035632271@nixpkgs.nixlore.dev>
In-Reply-To: <158080@nixpkgs.nixlore.dev>
References: <158080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158080#issuecomment-1035632271
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tomlkit` bump looks like it broke `remarshal` which is used by `pkgs.formats.{toml,yaml}` so there is probably a few broken modules and tests.

PR: https://github.com/NixOS/nixpkgs/pull/159074
