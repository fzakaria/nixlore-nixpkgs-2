From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.pyqldb: init at 3.2.2
Date: Sun, 27 Mar 2022 14:30:06 +0000
Message-ID: <165871.rc835915977@nixpkgs.nixlore.dev>
In-Reply-To: <165871.patch.a7cf1dfd8b41@nixpkgs.nixlore.dev>
References: <165871@nixpkgs.nixlore.dev> <165871.patch.a7cf1dfd8b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165871#discussion_r835915977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonconversion/default.nix b/pkgs/development/python-modules/jsonconversion/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    sha256 = "sha256-4hMY0N/Px+g5zn3YzNfDWPyi8Pglvd/c2N9SeC4JoZ0=";
> +  };
> +
> +  checkInputs = [ pytest-runner pytest numpy ];
> +
> +  meta = with lib; {
> +    description =
> +      "This python module helps converting arbitrary Python objects into JSON strings and back";

```suggestion
    description = "This python module helps converting arbitrary Python objects into JSON strings and back";
```
