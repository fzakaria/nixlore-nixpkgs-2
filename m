From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0verkill: fix darwin build
Date: Wed, 12 May 2021 21:03:13 +0000
Message-ID: <122657.c840094860@nixpkgs.nixlore.dev>
In-Reply-To: <122657@nixpkgs.nixlore.dev>
References: <122657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122657#issuecomment-840094860
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this fixes the build, macos 10.15. Not sure if this is the way _I'd_ override the stdenv vs doing it at `all-packages.nix` level, but we could discuss that till the cows came home.
