From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use separate bin output for multiple packages
Date: Sun, 11 Jun 2023 16:03:03 +0000
Message-ID: <237028.c1586228007@nixpkgs.nixlore.dev>
In-Reply-To: <237028@nixpkgs.nixlore.dev>
References: <237028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237028#issuecomment-1586228007
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could also be just a list of packages changed in this way in the release notes for 23.11. I think this is general knowledge that packages can have multiple outputs and `lib.getBin` needs to be used for reliable Nix code.
