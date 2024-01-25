From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Thu, 25 Jan 2024 22:54:49 +0000
Message-ID: <228051.c1911126295@nixpkgs.nixlore.dev>
In-Reply-To: <228051@nixpkgs.nixlore.dev>
References: <228051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228051#issuecomment-1911126295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use [`builtins.deepSeq`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-deepSeq) to force a deep evaluation ;)
