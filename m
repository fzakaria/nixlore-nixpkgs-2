From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wg-quick doesn't work with systemd-resolved
Date: Sun, 26 Sep 2021 13:58:29 +0000
Message-ID: <139526.c927311015@nixpkgs.nixlore.dev>
In-Reply-To: <139526@nixpkgs.nixlore.dev>
References: <139526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139526#issuecomment-927311015
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since wg-quick itself uses resolvconf and has problems with systemd-resolved, this doesn't seem like a NixOS bug to me.

wg-quick works with both openresolv's resolvconf and systemd's resolvconf, depending on what's in PATH. This is a Nix bug.
