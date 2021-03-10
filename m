From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Wed, 10 Mar 2021 10:30:11 +0000
Message-ID: <115729.rc591329966@nixpkgs.nixlore.dev>
In-Reply-To: <115729.patch.cd299365778d@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev> <115729.patch.cd299365778d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#discussion_r591329966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmigemo/default.nix b/pkgs/development/python-modules/cmigemo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.1.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "7313aa3007f67600b066e04a4805e444563d151341deb330135b4dcdf6444626";
> +  };
> +
> +  propagatedBuildInputs = [ six pkgs.cmigemo ];

```suggestion
  propagatedBuildInputs = [ six cmigemo ];
```
