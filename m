From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xorg.xorgserver: 1.20.13 -> 21.1.3"
Date: Tue, 31 May 2022 16:56:33 +0000
Message-ID: <174140.c1142385801@nixpkgs.nixlore.dev>
In-Reply-To: <174140@nixpkgs.nixlore.dev>
References: <174140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174140#issuecomment-1142385801
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The very easiest way I know is to check out nixpkgs of whatever version you want, cherry-pick this pair of commits, and use the above syntax with a local directory instead of URL.

Almost all packages should be in cache: https://hydra.nixos.org/jobset/nixpkgs/staging-next
