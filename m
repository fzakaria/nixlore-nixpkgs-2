From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer.*: increase RAM for the VM
Date: Sun, 15 Jan 2023 14:56:37 +0000
Message-ID: <210919.c1383171872@nixpkgs.nixlore.dev>
In-Reply-To: <210919@nixpkgs.nixlore.dev>
References: <210919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210919#issuecomment-1383171872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds OK to merge that.  I expect we sufficiently test the manual elsewhere, and speeding up the installer tests will be a nice bonus.

EDIT: at least I hope that it's rather unlikely to run into an issue only detected in our channel blockers by something triggered by `documentation.enable = true;`

Opened as https://github.com/NixOS/nixpkgs/pull/210930
