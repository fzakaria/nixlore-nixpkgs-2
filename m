From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.8 -> 7.0.2
Date: Sat, 11 Feb 2023 11:15:01 +0000
Message-ID: <215699.c1426701574@nixpkgs.nixlore.dev>
In-Reply-To: <215699@nixpkgs.nixlore.dev>
References: <215699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215699#issuecomment-1426701574
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We just need to condition https://github.com/NixOS/nixpkgs/blob/e5530aba13caff5a4f41713f1265b754dc2abfd8/pkgs/development/tools/misc/texinfo/common.nix#L61-L65 on version < 7.
