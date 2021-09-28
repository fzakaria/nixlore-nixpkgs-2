From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-msrplib: init at 0.21.1
Date: Tue, 28 Sep 2021 20:44:35 +0000
Message-ID: <139557.rc717949804@nixpkgs.nixlore.dev>
In-Reply-To: <139557.rc717928652@nixpkgs.nixlore.dev>
References: <139557@nixpkgs.nixlore.dev> <139557.rc717928652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139557#discussion_r717949804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-msrplib/default.nix b/pkgs/development/python-modules/python3-msrplib/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "AGProjects";
> +    repo = "python3-msrplib";
> +    rev = "5bd069620d436d5a65e1c369e43cc6b88857fb9e"; # No tag for latest version
> +    sha256 = "sha256-z0gF/oQW/h3qiCL1cFWBPK7JYzLCNAD7/dg7HfY4rig=";
> +  };
> +
> +  propagatedBuildInputs = [ python3-application python3-gnutls python3-eventlib twisted zope_interface ];
> +

It is required actually. What about cheeckPhase?
