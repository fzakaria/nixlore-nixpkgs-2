From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio{,-plugins}: move to by-name
Date: Sun, 13 Dec 2026 11:35:57 +0000
Message-ID: <601677.c7671463767@nixpkgs.nixlore.dev>
In-Reply-To: <601677@nixpkgs.nixlore.dev>
References: <601677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601677#issuecomment-7671463767
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question: why not move the plugins directory inside `pkgs/by-name/ob/obs-studio`, so that you don't need a stub package?

AFAIK the idea is to do like libretroPackages does in a later PR: use a helper like [mkLibretroCore.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix) for the plugins. this PR only does the initial move.
