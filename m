From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.krb5: init at 0.4.1, python310Packages.k5test: 0.10.1 -> 0.10.3
Date: Tue, 07 Mar 2023 10:13:35 +0000
Message-ID: <202430.rc1127637170@nixpkgs.nixlore.dev>
In-Reply-To: <202430.patch.53cd415b1f79@nixpkgs.nixlore.dev>
References: <202430@nixpkgs.nixlore.dev> <202430.patch.53cd415b1f79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202430#discussion_r1127637170
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/krb5/default.nix b/pkgs/development/python-modules/krb5/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    repo = "pykrb5";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-aifu99CDT/RtDmqIK3SAQATDCvbR9FvwRR2L3hYG0gs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cython
> +    pkgs.krb5

```suggestion
    libkrb5
```
could be an option around passing in pkgs
