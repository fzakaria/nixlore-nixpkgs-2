From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamlpath: init at 3.6.3
Date: Tue, 30 Nov 2021 18:41:25 +0000
Message-ID: <147378.rc759562184@nixpkgs.nixlore.dev>
In-Reply-To: <147378@nixpkgs.nixlore.dev>
References: <147378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147378#discussion_r759562184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlpath/default.nix b/pkgs/development/python-modules/yamlpath/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +        sha256 = "EGvI1txqD/fJGWpHVwQyA29B1Va3eca05hgIX1fjnmc=";
> +      };
> +    }
> +  );
> +in
> +buildPythonPackage rec {
> +  pname = "yamlpath";
> +  version = "3.6.3";

```suggestion
  version = "3.6.3";
  disabled = pythonOlder "3.6";
```
