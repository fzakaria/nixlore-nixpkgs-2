From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-snap7: init 0.11
Date: Sun, 13 Sep 2020 04:35:50 +0000
Message-ID: <97881.rc487480050@nixpkgs.nixlore.dev>
In-Reply-To: <97881.patch.0dba8adaab7e@nixpkgs.nixlore.dev>
References: <97881@nixpkgs.nixlore.dev> <97881.patch.0dba8adaab7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97881#discussion_r487480050
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snap7/default.nix b/pkgs/development/python-modules/python-snap7/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "2vg58l8kvy1PE7X+bnuCCKApJInMPkIbt8wd6u0FERA=";
> +  };
> +
> +  buildInput = [ six ];
> +  propagatedBuildInputs = [ setuptools ];

```suggestion
  propagatedBuildInputs = [ setuptools six ];
```
