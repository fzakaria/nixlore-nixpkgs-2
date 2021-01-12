From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Tue, 12 Jan 2021 07:41:50 +0000
Message-ID: <108978.c758470312@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-758470312
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. So as long as `hydra-eval-jobs` exits zero, all is fine, and one should test both `pkgs/top-level/release.nix` and `nixos/release.nix`. Thanks for the help, I'll keep this in mind for the next time. Since I didn't say so earlier: thanks for catching and fixing the issue.
