From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmid: fix cross-compilation
Date: Tue, 16 Nov 2021 23:55:11 +0000
Message-ID: <146229.c970875126@nixpkgs.nixlore.dev>
In-Reply-To: <146229@nixpkgs.nixlore.dev>
References: <146229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146229#issuecomment-970875126
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, `nix build .#pkgsCross.aarch64-multiplatform.gmid` builds on x86_64-linux
