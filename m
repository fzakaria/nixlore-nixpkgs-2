From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mss: init at 6.0.0
Date: Sun, 27 Sep 2020 00:47:54 +0000
Message-ID: <98898.rc495511089@nixpkgs.nixlore.dev>
In-Reply-To: <98898.patch.3a1ffcdc1e38@nixpkgs.nixlore.dev>
References: <98898@nixpkgs.nixlore.dev> <98898.patch.3a1ffcdc1e38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98898#discussion_r495511089
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0dicp55adbqxb7hqlck95hngb1klv5s26lszw3xim30k18bwqaxl";
> +  };
> +
> +  propagatedBuildInputs = [ ];
> +
> +  prePatch = ''
> +    # By default it attempts to build Windows-only functionality

please put comments outside of code blocks as much as possible. Helps to reduce rebuilds when editing comments.
```suggestion
  # By default it attempts to build Windows-only functionality
  prePatch = ''
```
