From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 22:04:06 +0000
Message-ID: <105846.rc537133743@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.c03300d28455@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.c03300d28455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r537133743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplist/default.nix b/pkgs/development/libraries/libplist/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "libimobiledevice";
>      repo = pname;
> -    rev = "42bb64ba966082b440cb68cbdadf317f44710017";
> -    sha256 = "19yw80yblq29i2jx9yb7bx0lfychy9dncri3fk4as35kq5bf26i8";
> +    rev = "2.2.0";

```suggestion
    rev = version;
```
