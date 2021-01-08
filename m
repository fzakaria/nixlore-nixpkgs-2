From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.criticality-score: init at 1.0.7
Date: Fri, 08 Jan 2021 17:54:39 +0000
Message-ID: <108794.rc554100985@nixpkgs.nixlore.dev>
In-Reply-To: <108794.r564464477@nixpkgs.nixlore.dev>
References: <108794@nixpkgs.nixlore.dev> <108794.r564464477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108794#discussion_r554100985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/criticality_score/default.nix b/pkgs/development/python-modules/criticality_score/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0i811a27i87z3j1rw0dwrnw8v0ckbd918ms6shjawhs4cnb1c6x8";
> +  };
> +
> +  propagatedBuildInputs = [ PyGithub python-gitlab ];
> +
> +  # tests are not included in pypi distributions and would require lots of
> +  # optional dependencies
> +  doCheck = true;

```suggestion
  doCheck = true;
  pythonImportsCheck = [ "criticality_score" ];
```
