From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Thu, 01 Apr 2021 11:54:00 +0000
Message-ID: <104919.rc605594351@nixpkgs.nixlore.dev>
In-Reply-To: <104919.patch.59318f5570d6@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev> <104919.patch.59318f5570d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#discussion_r605594351
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expiringdict/default.nix b/pkgs/development/python-modules/expiringdict/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    coveralls
> +    mock
> +    nose
> +  ];
> +
> +  checkPhase = ''
> +    nosetests -v --with-coverage --cover-package=expiringdict
> +  '';

```suggestion
  '';
  
  pythonImportsCheck = [ "expiringdict" ];
```
