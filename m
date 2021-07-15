From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Thu, 15 Jul 2021 20:06:35 +0000
Message-ID: <128749.c880979030@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-880979030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> takes a fetchurled lock file as an input

That wont work for everything because upstream does not always provide an (up to date) lock file.

> fetches the modules using fetchurl during the build

npm can take anything as a downloaded file and we already fetching random git repos in nodePackages right now.
