From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.astropy: 5.2.1 -> 5.2.2
Date: Thu, 14 Sep 2023 14:41:46 +0000
Message-ID: <231817.c1719592318@nixpkgs.nixlore.dev>
In-Reply-To: <231817@nixpkgs.nixlore.dev>
References: <231817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231817#issuecomment-1719592318
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Astropy builds for me on macos 10.15 & nixos x86_64 with this.

The point of this PR was to update `python3.pkgs.astropy` so that `python3.pkgs.astroquery` won't fail to build. This PR didn't succeed in that.
