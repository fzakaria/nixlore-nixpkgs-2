From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustscan: init at 1.8.0
Date: Sat, 29 Aug 2020 17:52:59 +0000
Message-ID: <96576.c683322382@nixpkgs.nixlore.dev>
In-Reply-To: <96576@nixpkgs.nixlore.dev>
References: <96576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96576#issuecomment-683322382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you enable Nix sandboxing, it should not make a big difference. Unless you are on macOS, where things are a bit trickier.

I installed nix on Debian with the help of the package ``nix-setup-systemd``. It has sandboxing disabled but as far as I can tell it is only because it fails on aarch64. I am on x84_amd64 so I will probably make my next contributions with sandboxing enabled. Thanks for the heads up.
