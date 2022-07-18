From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.quickfix: init at 1.15.1
Date: Mon, 18 Jul 2022 11:14:24 +0000
Message-ID: <159750.rc923245133@nixpkgs.nixlore.dev>
In-Reply-To: <159750.patch.62f84a27fb25@nixpkgs.nixlore.dev>
References: <159750@nixpkgs.nixlore.dev> <159750.patch.62f84a27fb25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159750#discussion_r923245133
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quickfix/default.nix b/pkgs/development/python-modules/quickfix/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-41ZK0t0VWJLcdEltb02xeUvY+fdEUMy7RVcf+qKBXaI=";
> +  };
> +
> +  meta = with lib; {
> +    description = "FIX Engine Library";
> +    homepage = "https://github.com/quickfix/quickfix/";
> +    license = licenses.free;

We can give more descriptive license.
```suggestion
    license = {
      fullName = "The QuickFIX Software License, Version 1.0";
      free = true;
      redistributable = true;
      url = "https://github.com/quickfix/quickfix/blob/master/LICENSE";
    };
```
