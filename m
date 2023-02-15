From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_latest: 14 -> 15
Date: Wed, 15 Feb 2023 09:19:04 +0000
Message-ID: <213202.c1430997492@nixpkgs.nixlore.dev>
In-Reply-To: <213202@nixpkgs.nixlore.dev>
References: <213202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213202#issuecomment-1430997492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg still [showed](https://gist.github.com/5ec0c89b02c77fe611a423284164121f) around 4.7k rebuilds (total summed over all platforms).

Anyway, for fixing regressions I rebased on an OK `master` commit and here's Hydra's comparison: https://hydra.nixos.org/eval/1790712?compare=1790698  (`*-linux` only, at least for now)

EDIT: marked as "draft" to make it clear that this shouldn't be merged yet (and probably not to `master` anyway).
