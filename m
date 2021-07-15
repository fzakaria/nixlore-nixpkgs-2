From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level/release-haskell.nix: add agda packages and test to jobset
Date: Thu, 15 Jul 2021 12:05:53 +0000
Message-ID: <130263.rc670399334@nixpkgs.nixlore.dev>
In-Reply-To: <130263.patch.7d20323b117e@nixpkgs.nixlore.dev>
References: <130263@nixpkgs.nixlore.dev> <130263.patch.7d20323b117e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130263#discussion_r670399334
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -275,6 +278,8 @@ let
>            jobs.haskellPackages.hopenssl
>            jobs.haskellPackages.hsemail
>            jobs.haskellPackages.hsyslog
> +          # simple regression test for agda which is updated via haskellPackages
> +          jobs.nixosTests.agda

I'm against adding this to `mergeable` unless there is someone on @NixOS/haskell that is willing to fix this when it breaks.  @sternenseemann would you be willing to do this?  If so, could you add yourself as a maintainer to `nixos/tests/agda.nix`?

----------------------------------

Other than that, this PR LGTM.
