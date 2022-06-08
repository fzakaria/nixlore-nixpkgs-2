From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.black: disable test on aarch64-linux
Date: Wed, 08 Jun 2022 20:38:02 +0000
Message-ID: <176410.c1150389110@nixpkgs.nixlore.dev>
In-Reply-To: <176410@nixpkgs.nixlore.dev>
References: <176410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176410#issuecomment-1150389110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "too many open files" problem is really bad.  It seems unavoidable on Hydra, even after many restarts.  Currently blocking `nixos-22.05` channel; I also see it on staging-small jobset.

Though maybe @grahamc can ensure that PR #176558 (or something similar) gets very soon deployed to the aarch64-linux builders?
