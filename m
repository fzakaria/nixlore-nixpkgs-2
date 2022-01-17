From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-freezegun: init at 1.1.6
Date: Mon, 17 Jan 2022 23:25:57 +0000
Message-ID: <155422.rc786330037@nixpkgs.nixlore.dev>
In-Reply-To: <155422.patch.7cf0869f4189@nixpkgs.nixlore.dev>
References: <155422@nixpkgs.nixlore.dev> <155422.patch.7cf0869f4189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155422#discussion_r786330037
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-freezegun/default.nix b/pkgs/development/python-modules/types-freezegun/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0kxiv0yjbbvp1zx694ir149b26kjzvb6600fh397v32b8jvs8w2w";
> +  };
> +
> +  # Module doesn't have tests
> +  doCheck = false;

It looks like unit tests are available on github: https://github.com/python/typeshed/tree/master/tests. Otherwise, I think you could use [`pythonImportsCheck`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck).
