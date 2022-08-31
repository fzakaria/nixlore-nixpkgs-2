From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `command-not-found` flake support
Date: Wed, 31 Aug 2022 20:39:41 +0000
Message-ID: <187894.c1233398729@nixpkgs.nixlore.dev>
In-Reply-To: <187894@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894#issuecomment-1233398729
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem. My workaround is to have a channel just for `command-not-found`. Perhaps separate from this PR, but maybe there's a better way to integrate with flakes?

EDIT: to clarify commands are still resolved to nix packages with the `programs.sqllite` from the nixpkgs channel. But this adds the option to install the programs with flakes. This may lead to errors if the package in the nixpkgs channel doesn't match the system flake's nixpkgs. But AFAIK package renames aren't common and this is better than nothing.
