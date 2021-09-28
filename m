From: "twpayne" <twpayne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chezmoi: 2.1.6 -> 2.4.0
Date: Tue, 28 Sep 2021 16:30:52 +0000
Message-ID: <138102.c929389448@nixpkgs.nixlore.dev>
In-Reply-To: <138102@nixpkgs.nixlore.dev>
References: <138102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138102#issuecomment-929389448
X-GitHub-Login: twpayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> package github.com/twpayne/chezmoi/v2: build constraints exclude all Go files in /tmp/nix-build-chezmoi-2.4.0.drv-0/source

chezmoi needs to be built with Go version 1.17 or later. This error indicates that it's being built with an earlier version of Go.
