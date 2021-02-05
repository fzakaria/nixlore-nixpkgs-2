From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add impure-cmds
Date: Fri, 05 Feb 2021 01:21:41 +0000
Message-ID: <109626.c773715003@nixpkgs.nixlore.dev>
In-Reply-To: <109626@nixpkgs.nixlore.dev>
References: <109626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109626#issuecomment-773715003
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO we should just revert the change to pkgs/top-level/all-packages.nix and keep impure stuff in `darwin.sudo`
