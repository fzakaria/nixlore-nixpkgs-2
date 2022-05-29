From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pikepdf: fix build on aarch64-darwin
Date: Sun, 29 May 2022 00:12:15 +0000
Message-ID: <175207.c1140347349@nixpkgs.nixlore.dev>
In-Reply-To: <175207@nixpkgs.nixlore.dev>
References: <175207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175207#issuecomment-1140347349
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does macOS simply refuse to run any shell command containing `/etc/passwd`?

Might be because I have `sandbox = relaxed` in `/etc/nix/nix.conf`.
