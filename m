From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: switch to official CRAN repository
Date: Tue, 04 Apr 2023 23:31:44 +0000
Message-ID: <224451.rc1157861699@nixpkgs.nixlore.dev>
In-Reply-To: <224451.patch.3e6b47a0073e@nixpkgs.nixlore.dev>
References: <224451@nixpkgs.nixlore.dev> <224451.patch.3e6b47a0073e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224451#discussion_r1157861699
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

You can remove "snapshot" here since CRAN doesn't have them
