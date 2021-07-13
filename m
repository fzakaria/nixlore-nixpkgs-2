From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: don't fetch everything when given a hash
Date: Tue, 13 Jul 2021 18:59:30 +0000
Message-ID: <130040.c879325284@nixpkgs.nixlore.dev>
In-Reply-To: <130040@nixpkgs.nixlore.dev>
References: <130040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130040#issuecomment-879325284
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I can also confirm this would significantly decrease the download requirements for various repos in the `lineageos` flavor, since they do not provide tagged releases.  (e.g. vendor/google goes from 3GiB to 1.1GiB)

Thanks!
