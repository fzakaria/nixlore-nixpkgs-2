From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd 2.095.1 -> 2.096.1
Date: Sun, 30 May 2021 17:45:30 +0000
Message-ID: <124758.c851035923@nixpkgs.nixlore.dev>
In-Reply-To: <124758@nixpkgs.nixlore.dev>
References: <124758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124758#issuecomment-851035923
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review, but those are unrelated. In reality, `sourcebuild.nix` is the former `default.nix`, with default hashes and default version removed plus dmdBootstrap argument removed. Nothing inside `mkDerivation` has changed.
