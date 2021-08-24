From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39packages.mpldatacursor: init at 0.7.1
Date: Tue, 24 Aug 2021 21:10:21 +0000
Message-ID: <135534.rc695219400@nixpkgs.nixlore.dev>
In-Reply-To: <135534.patch.8349ef5050b8@nixpkgs.nixlore.dev>
References: <135534@nixpkgs.nixlore.dev> <135534.patch.8349ef5050b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135534#discussion_r695219400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpldatacursor/default.nix b/pkgs/development/python-modules/mpldatacursor/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.7.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "738afeb4c71e1586796b30eddedfc4790619062f745874cdf1e45336a32df0bf";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib  ];

```suggestion
  propagatedBuildInputs = [ matplotlib ];
```
