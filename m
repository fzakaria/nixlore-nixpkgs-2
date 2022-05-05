From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "gcc: 11.2.0 -> 11.3.0" for aarch64-darwin
Date: Thu, 05 May 2022 19:41:17 +0000
Message-ID: <171611.c1118979196@nixpkgs.nixlore.dev>
In-Reply-To: <171611@nixpkgs.nixlore.dev>
References: <171611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171611#issuecomment-1118979196
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-darwin apparently also runs into some gcc11 issue now, though of a different kind: https://hydra.nixos.org/build/175546330

so I wonder if we'll end up... just simplifying the condition of this PR.
