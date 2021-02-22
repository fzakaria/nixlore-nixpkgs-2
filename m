From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sagemaker: 2.24.5 -> 2.25.1
Date: Mon, 22 Feb 2021 07:35:01 +0000
Message-ID: <113955.c783158384@nixpkgs.nixlore.dev>
In-Reply-To: <113955@nixpkgs.nixlore.dev>
References: <113955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113955#issuecomment-783158384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, keeping tabs open does not always update comments and GitHub decided to show me everything after the build results after I merged this.

> pythonImportsCheck = [ "sagemaker" ];

it already has that but the executable script is missing a dependency.

The error always happens if you don't supply a path or --help.

https://github.com/NixOS/nixpkgs/pull/113978
