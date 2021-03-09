From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.defcon: 0.7.2 -> 0.8.0
Date: Tue, 09 Mar 2021 10:35:00 +0000
Message-ID: <115503.rc590197046@nixpkgs.nixlore.dev>
In-Reply-To: <115503.patch.02944a45d9a5@nixpkgs.nixlore.dev>
References: <115503@nixpkgs.nixlore.dev> <115503.patch.02944a45d9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115503#discussion_r590197046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/defcon/default.nix b/pkgs/development/python-modules/defcon/default.nix
> @@ -1,18 +1,22 @@
> [...]
>      inherit pname version;
> -    sha256 = "1lfqsvxmq1j0nvp26gidnqkj1dyxv7jalc6i7fz1r3nc7niflrqr";
> +    sha256 = "028j7i39m75fnbyc6jsvwwiz31vq4slxwf47y6yszy1qn61xkcna";
>      extension = "zip";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools_scm

```suggestion
    setuptools-scm
```
