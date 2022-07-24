From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Sun, 24 Jul 2022 07:10:25 +0000
Message-ID: <179681.c1193261632@nixpkgs.nixlore.dev>
In-Reply-To: <179681@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#issuecomment-1193261632
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that umockdev fixes for system 251: https://github.com/martinpitt/umockdev/pull/181 - landed in [0.17.10](https://github.com/martinpitt/umockdev/releases/tag/0.17.10), we have 0.17.9 at this moment: https://github.com/NixOS/nixpkgs/blob/a1439bc96590dae913369f4515ca3df6ca1a1556/pkgs/development/libraries/umockdev/default.nix#L22.

It seems we need to just bump umockdev.
