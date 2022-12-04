From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.twisted: 22.8.0 -> 22.10.0
Date: Sun, 04 Dec 2022 08:26:50 +0000
Message-ID: <201130.c1336348692@nixpkgs.nixlore.dev>
In-Reply-To: <201130@nixpkgs.nixlore.dev>
References: <201130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201130#issuecomment-1336348692
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this broke the build/tests on aarch64-darwin:
 - https://hydra.nixos.org/build/200269778
 - ofBorg attempt in 22.11 backport
   https://logs.nix.ci/?key=nixos/nixpkgs.203401&attempt_id=a4a5e395-6893-4128-a822-b8c5e87c5458

(The other three platforms built OK on `staging-next`.)
