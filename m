From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Mon, 19 Apr 2021 22:50:34 +0000
Message-ID: <119892.rc616227806@nixpkgs.nixlore.dev>
In-Reply-To: <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev> <119892.patch.59740b02a7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#discussion_r616227806
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-python/default.nix b/pkgs/development/python-modules/deezer-python/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0j3p0ckvkxaq3ng2f13bjhyxxiz0acm7yrsn7x5hmyjy0sk3mjcm";
> +  };
> +
> +  disabled = !isPy3k;
> +
> +  propagatedBuildInputs = [ requests tornado ];
> +

```suggestion
  propagatedBuildInputs = [ requests tornado ];

  pythonImportsCheck = [ "deezer" ];
```
