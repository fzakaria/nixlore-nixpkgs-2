From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd: Adapt to BSD-common infra changes for FreeBSD
Date: Thu, 06 Oct 2022 04:57:56 +0000
Message-ID: <194698.rc988551244@nixpkgs.nixlore.dev>
In-Reply-To: <194698.patch.044163d6ef47@nixpkgs.nixlore.dev>
References: <194698@nixpkgs.nixlore.dev> <194698.patch.044163d6ef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194698#discussion_r988551244
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -297,13 +298,14 @@ in lib.makeScopeWithSplicing
>        mandoc groff rsync
>      ];
>      skipIncludesPhase = true;
> -    buildInputs = with self; compatIfNeeded ++ [ fts ];

`fts` doesn't appear to be needed.
