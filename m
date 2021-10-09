From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/install-grub: add classes to NixOS entry
Date: Sat, 09 Oct 2021 02:32:24 +0000
Message-ID: <122481.c939208797@nixpkgs.nixlore.dev>
In-Reply-To: <122481@nixpkgs.nixlore.dev>
References: <122481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122481#issuecomment-939208797
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I just got around to being able to test this change for GRUB 1.

I used `nix-build nixos/release-combined.nix -A nixos.tests.installer.grub1.x86_64-linux` and according to the log it works.
