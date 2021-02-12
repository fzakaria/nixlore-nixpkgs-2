From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: name -> pname, version, clarify license
Date: Fri, 12 Feb 2021 14:03:05 +0000
Message-ID: <112859.c778213858@nixpkgs.nixlore.dev>
In-Reply-To: <112859@nixpkgs.nixlore.dev>
References: <112859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112859#issuecomment-778213858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this still build without the `buildPackages.` specifiers? I think since these are nativeBuildInputs they are already handled by callPackage's splicing logic.
> https://github.com/NixOS/nixpkgs/blob/275db73475e304c3989539c7ccc66a4e01878575/pkgs/tools/misc/bc/default.nix#L23

I didn't want to touch those and break something. I just did a drive by cleanup while looking through all my packages.
