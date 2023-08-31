From: "ktrinh-anduril" <ktrinh-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kernel: Deduplicate availableKernelModules settings
Date: Thu, 31 Aug 2023 01:06:20 +0000
Message-ID: <252216.c1700150104@nixpkgs.nixlore.dev>
In-Reply-To: <252216@nixpkgs.nixlore.dev>
References: <252216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252216#issuecomment-1700150104
X-GitHub-Login: ktrinh-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that's true, is there a better way to deduplicate it but also not bloat other people's stuffs? Maybe we need more options of what to include or just put the common parts in `includeDefaultModules` and the more bloaty stuffs in all-hardware.nix?
