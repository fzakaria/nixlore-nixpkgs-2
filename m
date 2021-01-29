From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylink-square: init at 0.8.1
Date: Fri, 29 Jan 2021 16:14:01 +0000
Message-ID: <111158.rc566931534@nixpkgs.nixlore.dev>
In-Reply-To: <111158.patch.fbd5130605df@nixpkgs.nixlore.dev>
References: <111158@nixpkgs.nixlore.dev> <111158.patch.fbd5130605df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111158#discussion_r566931534
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.8.1";
> +
> +  src = fetchPypi {
> +   inherit pname version;
> +   sha256 = "1r062scm1dk58ji2329h2yf3iz18br0scn29d48w58icbzipr6wq";
> +  };
> +
> +  doCheck = false;

The upstream project has [tests](https://github.com/square/pylink/tree/master/tests). If GitHub is used as source then it could be perhaps possible to run them or at least a subset of them.
