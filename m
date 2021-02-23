From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fiblary3: init at 0.1.12
Date: Tue, 23 Feb 2021 08:33:27 +0000
Message-ID: <114049.rc580848131@nixpkgs.nixlore.dev>
In-Reply-To: <114049.r596092220@nixpkgs.nixlore.dev>
References: <114049@nixpkgs.nixlore.dev> <114049.r596092220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114049#discussion_r580848131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiblary3/default.nix b/pkgs/development/python-modules/fiblary3/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.1.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ab666088d1996e1cc510ff91c9ff00ac14c7304d327d478ad948b3ea0c27668e";
> +  };
> +
> +  disabled = !isPy3k;

```suggestion
```
