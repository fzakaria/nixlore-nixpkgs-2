From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Tue, 14 Mar 2023 15:11:24 +0000
Message-ID: <212799.c1468290996@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1468290996
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `unstable.boot` makes no sense. The `boot.kernelPackages` attribute is part of your NixOS configuration and points to a kernel package set, e.g. `pkgs.linuxPackages`. And `unstable` is basically another package set, like `pkgs`.
