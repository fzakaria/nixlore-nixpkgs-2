From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.setuptools-rust: cleanup, add pythonImportsCheck
Date: Thu, 04 Mar 2021 09:11:20 +0000
Message-ID: <115009.c790457273@nixpkgs.nixlore.dev>
In-Reply-To: <115009@nixpkgs.nixlore.dev>
References: <115009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115009#issuecomment-790457273
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This broke the build of multiple dependencies of pandoc:
> 
> How? Does any part of the Haskell or pandoc ecosystems rely indirectly on setuptools-rust?

Yes. This change caused a rebuild of GHC and thus all haskellPackages.
