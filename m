From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] .NET Global Tools
Date: Wed, 31 May 2023 12:10:01 +0000
Message-ID: <235041.c1570095591@nixpkgs.nixlore.dev>
In-Reply-To: <235041@nixpkgs.nixlore.dev>
References: <235041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235041#issuecomment-1570095591
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This all looks good to me, but:

> I put all those tools under the dotnetGlobalTools namespace for organization, but they can as well be in all-packages.nix, since they don't actually require anything special to run.

The expressions for the new packages don't have anything to abstract (e.g. common dependency, common source repo), so it seems natural for them to be directly in all-packages.nix.  I don't see an obvious precedent for using a namespace like that.
