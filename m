From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.mkDerivation: New `intermediates` output
Date: Fri, 28 Apr 2023 10:12:04 +0000
Message-ID: <227985.rc1180216314@nixpkgs.nixlore.dev>
In-Reply-To: <227985.patch.b278ca219517@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev> <227985.patch.b278ca219517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985#discussion_r1180216314
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/incremental/default.nix b/pkgs/test/haskell/incremental/default.nix
> @@ -0,0 +1,35 @@
> +# Demonstration of incremental builds for Haskell. Useful for speeding up CI.

Can we do btter than this? This test would succeed as well if the intermediates were just ignored.
