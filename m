From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.0 -> 2.4.1
Date: Mon, 08 May 2023 06:13:04 +0000
Message-ID: <229168.c1537810230@nixpkgs.nixlore.dev>
In-Reply-To: <229168@nixpkgs.nixlore.dev>
References: <229168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229168#issuecomment-1537810230
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something around pinentry input changed apparently.  Our VM tests regressed around that point.
https://hydra.nixos.org/build/218897070
https://hydra.nixos.org/build/218931684
Also mentioned on https://github.com/NixOS/nixpkgs/pull/229429#issuecomment-1537795091
