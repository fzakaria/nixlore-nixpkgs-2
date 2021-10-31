From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Sun, 31 Oct 2021 18:30:51 +0000
Message-ID: <138386.c955770505@nixpkgs.nixlore.dev>
In-Reply-To: <138386@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#issuecomment-955770505
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most recent update of the branch rebases it onto current `nixos-unstable` and adds an update for the `tsm-backup` nixos module: Some systemd sandboxing options are enabled.  Sadly, `dsmc` insists on root rights which leaves little room for sandboxing (see commit message for more information).
