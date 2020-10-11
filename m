From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.perfplot: 0.5.0 -> 0.8.4, fix build by packaging new dependencies
Date: Sun, 11 Oct 2020 01:54:19 +0000
Message-ID: <100168.rc502853631@nixpkgs.nixlore.dev>
In-Reply-To: <100168.patch.5b66067eb9fe@nixpkgs.nixlore.dev>
References: <100168@nixpkgs.nixlore.dev> <100168.patch.5b66067eb9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100168#discussion_r502853631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "willmcgugan";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0hv27b22x7dbx1i7nzsd8y8fymmvdak2hcx9242jwk4c1a7jr151";
> +  };
> +  format = "pyproject";
> +
> +  buildInputs = [ poetry ];

generally poetry is just used for packaging
```suggestion
  nativeBuildInputs = [ poetry ];
```
