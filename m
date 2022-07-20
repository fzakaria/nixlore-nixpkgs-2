From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] kexec-tools: fix build with elfv2 abi on ppc64be
Date: Wed, 20 Jul 2022 18:46:50 +0000
Message-ID: <180057.c1190632187@nixpkgs.nixlore.dev>
In-Reply-To: <180057@nixpkgs.nixlore.dev>
References: <180057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180057#issuecomment-1190632187
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: when you fetch a patch that is **not** dynamically generated, plain `fetchurl` is usually a better choice than `fetchpatch`.
