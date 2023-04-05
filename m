From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.schemdraw: init at 0.16, add dependencies
Date: Wed, 05 Apr 2023 23:12:53 +0000
Message-ID: <222012.rc1159113644@nixpkgs.nixlore.dev>
In-Reply-To: <222012.patch.46c2b72e19ee@nixpkgs.nixlore.dev>
References: <222012@nixpkgs.nixlore.dev> <222012.patch.46c2b72e19ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222012#discussion_r1159113644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ziafont/default.nix b/pkgs/development/python-modules/ziafont/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.5";
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromBitbucket {
> +    owner = "cdelker";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
