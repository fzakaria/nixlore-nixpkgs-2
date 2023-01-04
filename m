From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.18.0-rc1-1 -> 1.18.2-0
Date: Wed, 04 Jan 2023 16:17:00 +0000
Message-ID: <208623.c1371133855@nixpkgs.nixlore.dev>
In-Reply-To: <208623@nixpkgs.nixlore.dev>
References: <208623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208623#issuecomment-1371133855
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this (or the initial patch) are embedding the correct version into the go binary, but instead embedding the version of the gitea binary. The `preBuild` step from [The original gitea drv](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/version-management/gitea/default.nix#L37) probably needs to be copied in verbatium

Added `preBuild` step.
