From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: Fix build on non-Linux
Date: Thu, 20 Jul 2023 05:55:23 +0000
Message-ID: <244371.c1643287834@nixpkgs.nixlore.dev>
In-Reply-To: <244371@nixpkgs.nixlore.dev>
References: <244371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244371#issuecomment-1643287834
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd needs to be changed to use getOutput to get outputs. example `lib.getOutput "mount" pkgs.util-linux`

should target staging https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
