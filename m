From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Mon, 21 Feb 2022 19:02:37 +0000
Message-ID: <161196.rc811375022@nixpkgs.nixlore.dev>
In-Reply-To: <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev> <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#discussion_r811375022
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanodbc/default.nix b/pkgs/development/libraries/nanodbc/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DBUILD_STATIC_LIBS=ON"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nanodbc/nanodbc";

You can add `meta.changelog` to help future reviews when updating the package
```suggestion
    homepage = "https://github.com/nanodbc/nanodbc";
    changelog = "https://github.com/nanodbc/nanodbc/raw/v${version}/CHANGELOG.md";
```
