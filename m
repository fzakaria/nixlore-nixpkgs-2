From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages from `nodePackages_latest` don't result in executables in $PATH.
Date: Wed, 28 Sep 2022 14:16:23 +0000
Message-ID: <145432.c1260983113@nixpkgs.nixlore.dev>
In-Reply-To: <145432@nixpkgs.nixlore.dev>
References: <145432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145432#issuecomment-1260983113
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed by #193337, if anyone would like to test (`nodePackages.yarn` at least seems to work with `nodejs-18_x` on my system now)
