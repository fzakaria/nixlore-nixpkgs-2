From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Tue, 16 Feb 2021 22:06:56 +0000
Message-ID: <113151.c780148676@nixpkgs.nixlore.dev>
In-Reply-To: <113151@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#issuecomment-780148676
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval error might be fixed by rebasing on the latest `staging` (e.g. `git pull --rebase origin staging`) -- the double definition of `DRM_AMD_DC_DCN3_0` has been fixed.

EDIT: Yep, it was. Thanks :)
