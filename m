From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.durus: init at 4.2
Date: Thu, 28 Apr 2022 12:19:18 +0000
Message-ID: <170642.rc860821333@nixpkgs.nixlore.dev>
In-Reply-To: <170642.patch.49eeda13c607@nixpkgs.nixlore.dev>
References: <170642@nixpkgs.nixlore.dev> <170642.patch.49eeda13c607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170642#discussion_r860821333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/durus/default.nix b/pkgs/development/python-modules/durus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit version pname;
> +    sha256 = "sha256:1gzxg43zawwgqjrfixvcrilwpikb1ix9b7710rsl5ffk7q50yi3c";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [  ];
> +

```suggestion
```
