From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hatch-nodejs-version: init at 0.3.0
Date: Wed, 28 Sep 2022 17:00:53 +0000
Message-ID: <193032.rc982659163@nixpkgs.nixlore.dev>
In-Reply-To: <193032.patch.ea8d67487c9b@nixpkgs.nixlore.dev>
References: <193032@nixpkgs.nixlore.dev> <193032.patch.ea8d67487c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193032#discussion_r982659163
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-nodejs-version/default.nix b/pkgs/development/python-modules/hatch-nodejs-version/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    hatchling
> +  ];
> +
> +  propagatedBuildInputs = [
> +    hatchling
> +  ];

should only need one of these, assuming it's a python package
```suggestion
  propagatedBuildInputs = [
    hatchling
  ];
```
