From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crypthography cross build produces host's rust library
Date: Tue, 13 Dec 2022 06:54:53 +0000
Message-ID: <205807.c1347826719@nixpkgs.nixlore.dev>
In-Reply-To: <205807@nixpkgs.nixlore.dev>
References: <205807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205807#issuecomment-1347826719
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be something generic for all python packages with rust extension. I also tried other packages that use `setultools-rust`, and all I tried were built for the host platform, not for the target.

Probably somebody skilled with Cargo should look into it.
