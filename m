From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.surt: init at 0.3.1
Date: Wed, 14 Apr 2021 17:39:06 +0000
Message-ID: <119441.rc613447894@nixpkgs.nixlore.dev>
In-Reply-To: <119441.patch.a3354dc39c44@nixpkgs.nixlore.dev>
References: <119441@nixpkgs.nixlore.dev> <119441.patch.a3354dc39c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119441#discussion_r613447894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    py.test -v --cov surt tests/
> +
> +    runHook postCheck
> +  '';

```suggestion
  pytestFlagsArray = [ "-v" "--cov surt" ];
```
