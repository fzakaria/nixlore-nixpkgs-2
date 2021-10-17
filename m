From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pydal: init at 20210626.3
Date: Sun, 17 Oct 2021 09:52:54 +0000
Message-ID: <141808.rc730387154@nixpkgs.nixlore.dev>
In-Reply-To: <141808.patch.ecebb0d75fd2@nixpkgs.nixlore.dev>
References: <141808@nixpkgs.nixlore.dev> <141808.patch.ecebb0d75fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141808#discussion_r730387154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydal/default.nix b/pkgs/development/python-modules/pydal/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "043s52b7srqwwmj7rh783arqryilmv3m8dmmg9bn5sjgfi004jn4";
> +  };
> +
> +  propagatedBuildInputs = [
> +  ];

```suggestion

```
