From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinxcontrib-ditaa: Init at 1.0.1
Date: Tue, 12 Oct 2021 18:27:36 +0000
Message-ID: <141319.rc727390627@nixpkgs.nixlore.dev>
In-Reply-To: <141319.patch.7eb46b9274fd@nixpkgs.nixlore.dev>
References: <141319@nixpkgs.nixlore.dev> <141319.patch.7eb46b9274fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141319#discussion_r727390627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix b/pkgs/development/python-modules/sphinxcontrib-ditaa/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "0kpqqf7cn66i3zpmwb3rda847shlfdspcxngnjzhk2jwpn5k2ykm";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [ ditaa docutils sphinx ];
> +
> +  # no tests in package

```suggestion
  propagatedBuildInputs = [ ditaa docutils sphinx ];

  # no tests in package
  doCheck = false;
```

missing import check
