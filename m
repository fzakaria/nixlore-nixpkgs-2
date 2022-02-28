From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Mon, 28 Feb 2022 16:26:12 +0000
Message-ID: <94055.c1054432361@nixpkgs.nixlore.dev>
In-Reply-To: <94055@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#issuecomment-1054432361
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is causing some troubles because it’s relying on the unstable Nix C++ api and is broken with the latest unstable Nix − meaning that [it’s not possible to build a system with gnome and the latest Nix](https://github.com/NixOS/nix/issues/6176#issuecomment-1054384773) anymore.

Is there any strong reason for making the Nix support mandatory and on-by-default?
