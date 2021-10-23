From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 23 Oct 2021 00:36:29 +0000
Message-ID: <133984.c950027664@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-950027664
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Fix `pkgs/applications/version-management/sourcehut/update.sh` script to better find which file actually has the hash that must be updated.
- [X] Update to latest versions using the script. Notice the commit titled `sourcehut.srht-keys: 0.22.13 -> 0.22.13`, where the version stays the same, this is likely due to `go mod tidy` in the fixed-output derivation, used to update `go-redis`.
