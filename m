From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 14 Apr 2021 15:34:02 +0000
Message-ID: <119398.c819612522@nixpkgs.nixlore.dev>
In-Reply-To: <119398@nixpkgs.nixlore.dev>
References: <119398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119398#issuecomment-819612522
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I read [the new rules](https://github.com/nixos/rfcs/blob/master/rfcs/0085-nixos-release-stablization.md#restriction-timeline) right, starting from the next week we'll switch to

Correct, I was just about to make the same post :)

Restricted packages are listed: https://nixos.github.io/release-wiki/Release-Critical-Packages.html#list-of-release-critical-packages

essentially:
   - binutils
   - gcc
   - glibc
   - systemd
   
The implications are that breaking changes for the packages should not be merged into staging (already too late if it's already on staging, like this PR). Patches and other non-breaking changes are still welcome. Just want to prevent a lot of work for us before a release.
