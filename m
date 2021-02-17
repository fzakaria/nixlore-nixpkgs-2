From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPackages.ena: 2.3.0 -> 2.4.1
Date: Wed, 17 Feb 2021 18:24:51 +0000
Message-ID: <113365.c780755594@nixpkgs.nixlore.dev>
In-Reply-To: <113365@nixpkgs.nixlore.dev>
References: <113365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113365#issuecomment-780755594
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A backport might require conditionally using a version that works with 4.4 if the version on 20.09 currently supports 4.4. Otherwise it *could* bring a backward-incompatible change to 20.09.
