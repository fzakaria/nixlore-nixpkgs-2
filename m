From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 13:20:46 +0000
Message-ID: <187884.c1224068435@nixpkgs.nixlore.dev>
In-Reply-To: <187884@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#issuecomment-1224068435
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.3 is already several years old so bumping that should be fine IMO.

How are the hashes for the Perl packages obtained? There is a RFC about the usage of SRI hashes in Nixpkgs https://github.com/NixOS/rfcs/pull/131. There was a discussion recently about the usage of those hashes in the Python packages set. On PyPI they are shown in a different base. Using SRI hashes means you cannot directly compare hashes and this was considered a disadvantage. What is your view on that in case of Perl packages?
