From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylink-square: init at 0.8.1
Date: Fri, 29 Jan 2021 16:14:45 +0000
Message-ID: <111158.rc566932007@nixpkgs.nixlore.dev>
In-Reply-To: <111158.patch.fbd5130605df@nixpkgs.nixlore.dev>
References: <111158@nixpkgs.nixlore.dev> <111158.patch.fbd5130605df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111158#discussion_r566932007
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +   inherit pname version;
> +   sha256 = "1r062scm1dk58ji2329h2yf3iz18br0scn29d48w58icbzipr6wq";
> +  };
> +
> +  doCheck = false;
> +

Please add `pythonImportsCheck`.
