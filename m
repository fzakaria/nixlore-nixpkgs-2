From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Tue, 02 Aug 2022 09:49:10 +0000
Message-ID: <161005.c1202266202@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1202266202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The idea is that if `/nix/store` gets messed up you can always fall back to Alpine in order to fix things, sort of like the initrd shell (which is also busybox).

The nixos way to do this is to boot into a nixos live iso and reinstall the entire system or use nixos-enter if that just works.
