From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: switch to release tarball & fix cross shebang
Date: Tue, 30 Nov 2021 01:03:53 +0000
Message-ID: <147560.c982182960@nixpkgs.nixlore.dev>
In-Reply-To: <147560@nixpkgs.nixlore.dev>
References: <147560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147560#issuecomment-982182960
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably broke `nixos.tests.installer.separateBoot.x86_64-linux`, therefore blocking unstable-small.

Did you run the installer tests before merging this?
