From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Tue, 04 May 2021 08:04:59 +0000
Message-ID: <121655.rc625584907@nixpkgs.nixlore.dev>
In-Reply-To: <121655@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r625584907
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/hledger-properly-escape-quotes-csv.patch b/pkgs/development/haskell-modules/patches/hledger-properly-escape-quotes-csv.patch
> @@ -0,0 +1,15 @@
> +diff --git a/hledger-lib/Hledger/Read/CsvReader.hs b/hledger-lib/Hledger/Read/CsvReader.hs

This patch only includes the changed `CsvReader.hs` but no updated tests. How is this not an issue? You could also just `fetchpatch` the commit.
