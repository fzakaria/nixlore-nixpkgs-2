From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Thu, 08 Jun 2023 12:31:35 +0000
Message-ID: <146608.c1582498626@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-1582498626
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an opinion on adding impure pre-commit, so the following is just for context.

> [pre-commit-hooks.nix](https://github.com/cachix/pre-commit-hooks.nix/) may be a good option.

Installation of hooks via shellHook should be opt in, so I would only recommend that project after
 - https://github.com/cachix/pre-commit-hooks.nix/pull/261
