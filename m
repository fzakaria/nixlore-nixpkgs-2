From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord was updated and no longer works (again)
Date: Thu, 06 Aug 2020 19:09:13 +0000
Message-ID: <94806.c670140575@nixpkgs.nixlore.dev>
In-Reply-To: <94806@nixpkgs.nixlore.dev>
References: <94806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94806#issuecomment-670140575
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can do anything about that without Discord support. Currently when new version of Discord is being released the old one is immediately disabled. Discord could have gave time for distributions to update, but they don't. Compare with say Signal Desktop (another application that automatically disables old versions) which actually gives time for the package to be properly updated.

Could a bot automatically update Discord versions? Sure, but there is no real value in doing so. Discord versions in nixpkgs get updated quickly, and you would still need to wait for Hydra to build release.
