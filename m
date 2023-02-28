From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate + strip produces invalid rlib on Darwin
Date: Tue, 28 Feb 2023 09:49:09 +0000
Message-ID: <218712.c1447876093@nixpkgs.nixlore.dev>
In-Reply-To: <218712@nixpkgs.nixlore.dev>
References: <218712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218712#issuecomment-1447876093
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issues:

- https://github.com/kolloch/crate2nix/issues/263 (seems like a duplicate, it was even found via the same cfg_if crate)
- https://github.com/NixOS/nixpkgs/pull/185656: cctools update PR
- https://github.com/NixOS/nixpkgs/pull/196815: a different bug in strip
- https://github.com/NixOS/nixpkgs/pull/34227: a different bug in strip
