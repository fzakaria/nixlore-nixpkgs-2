From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: 949.0.1 -> 973.0.1
Date: Tue, 18 Oct 2022 18:16:41 +0000
Message-ID: <185656.c1282822825@nixpkgs.nixlore.dev>
In-Reply-To: <185656@nixpkgs.nixlore.dev>
References: <185656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185656#issuecomment-1282822825
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to bisection (by `@r-burns`), this PR broke the build of rustc on both platforms.
https://hydra.nixos.org/build/195608754
https://hydra.nixos.org/build/195573068
