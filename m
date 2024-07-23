From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Tue, 23 Jul 2024 15:35:09 +0000
Message-ID: <253610.c2245580335@nixpkgs.nixlore.dev>
In-Reply-To: <253610@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#issuecomment-2245580335
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto current master and:
- Put the package into `pkgs/by-name`
- Formatted the package and module according to RFC 166
- Enabled strict deps and rustfmt from native build inputs
- Moved the changelog entry to the correct release
- Removed `lib.mdDoc` again
- Removed it from systemPackages
- Switched to `lib.mkPackageOption`
- Switched the log level to an enum
- Moved the ACLs to tmpfiles rules
- Made settings and package per-network
- Removed the package from $PATH
- Stopped requiring network-online.target
- Set default log level to warn
