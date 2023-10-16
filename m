From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetCorePackages: refactor aliases to microsoft naming scheme
Date: Mon, 16 Oct 2023 06:32:36 +0000
Message-ID: <260946.r1679206933@nixpkgs.nixlore.dev>
In-Reply-To: <260946@nixpkgs.nixlore.dev>
References: <260946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260946#pullrequestreview-1679206933
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not a fan of this. This is basically a breaking change for no technical reason, only a rename that is not to everybody's preference.

We definitialy don't want to change what the no-postfix packages (`dotnet-sdk`, etc.) point to, it's been pretty established that they point to the latest LTS version. 

You can still add the `-preview` and `-lts` aliases without changing the existing no-postfix ones. If you want an alias for the stable channel, you can use `-sts` (for Standard Term Support)

@NixOS/dotnet
