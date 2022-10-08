From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: fix build on aarch64-darwin
Date: Sat, 08 Oct 2022 20:05:26 +0000
Message-ID: <184891.c1272389251@nixpkgs.nixlore.dev>
In-Reply-To: <184891@nixpkgs.nixlore.dev>
References: <184891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184891#issuecomment-1272389251
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, a test in exiv2 fails build on x86_64-darwin.  I expect that's happening since we only use rosetta on Hydra now.
https://hydra.nixos.org/job/nixpkgs/trunk/exiv2.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/staging-next-22.05/exiv2.x86_64-darwin
