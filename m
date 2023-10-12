From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Thu, 12 Oct 2023 12:14:51 +0000
Message-ID: <260299.rc1356725264@nixpkgs.nixlore.dev>
In-Reply-To: <260299.r1673998430@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev> <260299.r1673998430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#discussion_r1356725264
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/git.nix b/pkgs/development/libraries/rapidjson/git.nix

Remove `dotlambda` from the maintainers, since they only maintain the stable release, and rename this file to `unstable.nix` instead of `git.nix`, and this PR is good to merge :)
