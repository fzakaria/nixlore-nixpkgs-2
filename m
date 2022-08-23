From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 11:25:24 +0000
Message-ID: <187884.c1223931294@nixpkgs.nixlore.dev>
In-Reply-To: <187884@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#issuecomment-1223931294
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also cc @edolstra and @globin because of the fetchurl change. It seems reasonable but is it a good idea?
I verified that corepkgs fetchurl has a `hash` attribute from version 2.3 onwards
