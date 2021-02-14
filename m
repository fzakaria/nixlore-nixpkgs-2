From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Sun, 14 Feb 2021 17:34:45 +0000
Message-ID: <112764.c778811040@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778811040
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like @Infinisil's suggestion to implement a `cargoTarballHashVersion` feature after or in conjunction with this patch - in other words I don't think we can avoid this one last "treewide" checksum recalculation.

In the meantime I've modified the patch as suggested to drop the `name` altogether (instead of replacing it with `pname`), rebased it against the latest `nixpkgs:master` branch and recalculated the checksums once again. Please let me know when you expect to merge the patch so that I can be ready to rebase and recalculate checksums one last time before the merge. Thanks!
