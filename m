From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2021-12-25
Date: Sun, 09 Jan 2022 08:15:25 +0000
Message-ID: <152145.c1008250774@nixpkgs.nixlore.dev>
In-Reply-To: <152145@nixpkgs.nixlore.dev>
References: <152145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152145#issuecomment-1008250774
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310` [won't build](https://hydra.nixos.org/build/162685449) on x86_64-darwin; that causes the majority of total increase in build failures.  (Total for all platforms including aarch64-darwin now changed roughly like 4k -> 11k.)
