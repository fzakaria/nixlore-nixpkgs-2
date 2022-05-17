From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cgal: init at unstable-20220516
Date: Tue, 17 May 2022 05:43:14 +0000
Message-ID: <173278.rc874388769@nixpkgs.nixlore.dev>
In-Reply-To: <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
References: <173278@nixpkgs.nixlore.dev> <173278.patch.fa9e1bdfe8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173278#discussion_r874388769
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "CGAL";
> +    repo = "cgal-swig-bindings";
> +    rev = version;
> +    sha256 = "sha256-OBPm/VCeqGskmpkgaYWHuGhaDycOOTyWDhPt1Bi8Zns=";
> +  };
> +
> +  buildInputs = [ cgal_5 python3 ] ++ cgal_5.buildInputs;

```suggestion
  buildInputs = [ cgal_5 python ] ++ cgal_5.buildInputs;
```
