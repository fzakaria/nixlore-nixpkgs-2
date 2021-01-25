From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tts: unstable-2020-06-17 -> 0.0.9
Date: Mon, 25 Jan 2021 12:40:36 +0000
Message-ID: <110690.rc563693146@nixpkgs.nixlore.dev>
In-Reply-To: <110690.patch.996a8eb88e7b@nixpkgs.nixlore.dev>
References: <110690@nixpkgs.nixlore.dev> <110690.patch.996a8eb88e7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110690#discussion_r563693146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyworld/default.nix b/pkgs/development/python-modules/pyworld/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [
> +    cython
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +

```suggestion

  pythonImportsCheck = [ "pyworld" ];

```

nice to have to make sure it imports.
