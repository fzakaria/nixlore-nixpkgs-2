From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 20 Jun 2023 16:24:07 +0000
Message-ID: <238777.rc1235511284@nixpkgs.nixlore.dev>
In-Reply-To: <238777.r1488498390@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.r1488498390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1235511284
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/esdm/default.nix b/pkgs/applications/misc/esdm/default.nix

This doesn't really belong in `pkgs/applications` because an application is 
> A (typically large) program with a distinct user interface, primarily used interactively. 

See https://nixos.org/manual/nixpkgs/stable/#sec-hierarchy for guidance on where to place a package in the Nixpkgs hierarchy.  

It should probably go into `pkgs/tools/security` or if its only for Linux it can go into `pkgs/os-specific/linux`. 
I think its pretty fair to compare esdm to pcsclite which is in `pkgs/tools/security`
