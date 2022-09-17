From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 17:50:38 +0000
Message-ID: <191532.rc973611598@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.d1710a21fc46@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.d1710a21fc46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973611598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/language-tags/default.nix b/pkgs/development/python-modules/language-tags/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-4Ira3EMS64AM8I3SLmUm+m6V5vwtDYf8WDmVDvI+ZOw=";
> +  };
> +
> +  doCheck = true;
> +
> +  checkInputs = [
> +    pytest-cov

```suggestion
```
Please patch out the requirement for pytest-cov.
