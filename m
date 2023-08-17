From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 11:54:30 +0000
Message-ID: <249641.c1682153610@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682153610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe these misunderstandings are relatively common.

`nix-build --check` and `nix build --rebuild` are one way of forcing a rebuild of the explicitly specified derivation (but not its dependencies).
