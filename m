From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beautiful-date: init at 2.2.0
Date: Fri, 01 Sep 2023 12:03:53 +0000
Message-ID: <252762.rc1312941879@nixpkgs.nixlore.dev>
In-Reply-To: <252762.patch.a04ec10ad3ed@nixpkgs.nixlore.dev>
References: <252762@nixpkgs.nixlore.dev> <252762.patch.a04ec10ad3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252762#discussion_r1312941879
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautiful-date/default.nix b/pkgs/development/python-modules/beautiful-date/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-5xRmHaAPf1ps75cOINHkHT1aYb5UGLZGl0OHVQaMES0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python-dateutil
> +  ];
> +
> +  doCheck = true;

Not needed, this is the default.

```suggestion
```
