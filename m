From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.beautiful-date: init at 2.2.0
Date: Sat, 02 Sep 2023 03:00:07 +0000
Message-ID: <252762.rc1313703478@nixpkgs.nixlore.dev>
In-Reply-To: <252762.patch.a04ec10ad3ed@nixpkgs.nixlore.dev>
References: <252762@nixpkgs.nixlore.dev> <252762.patch.a04ec10ad3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252762#discussion_r1313703478
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautiful-date/default.nix b/pkgs/development/python-modules/beautiful-date/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-5xRmHaAPf1ps75cOINHkHT1aYb5UGLZGl0OHVQaMES0=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    python-dateutil
> +  ];
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
Please use nativeCheckInputs instead.
