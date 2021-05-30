From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Remove `python setup.py test` where used
Date: Sun, 30 May 2021 11:48:54 +0000
Message-ID: <124050.c850986993@nixpkgs.nixlore.dev>
In-Reply-To: <124050@nixpkgs.nixlore.dev>
References: <124050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124050#issuecomment-850986993
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Those are files that mention `setup.py test` and likely need attention:
> 
> A better way to search for files that need work is `rg --files-without-match "checkPhase|pytestCheckHook|doCheck" --iglob "pkgs/development/python-modules/**/*.nix"`.

These are packages that _might_ fail once the default is changed, but have no indication that they are actually relying on `setup.py test`.
