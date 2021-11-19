From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 19 Nov 2021 21:43:48 +0000
Message-ID: <146608.c974492254@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-974492254
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pre-commit-hooks.nix](https://github.com/cachix/pre-commit-hooks.nix/) may be a good option. It's a shell hook that configures pre-commit with a Nix-generated config. Also provides a derivation that runs the checks, for CI.
