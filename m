From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flatpak no launch some apps after update
Date: Wed, 11 Oct 2023 22:48:35 +0000
Message-ID: <250451.c1758651349@nixpkgs.nixlore.dev>
In-Reply-To: <250451@nixpkgs.nixlore.dev>
References: <250451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250451#issuecomment-1758651349
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/222678 on the latest nixos-unstable releleases. Now the desktop file just uses `flatpak` without an absolute path to the Nix store.
