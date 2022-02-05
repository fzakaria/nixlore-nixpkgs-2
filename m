From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyasn: init at 1.6.1
Date: Sat, 05 Feb 2022 21:02:38 +0000
Message-ID: <158130.rc800099708@nixpkgs.nixlore.dev>
In-Reply-To: <158130.patch.7b43f18c51d9@nixpkgs.nixlore.dev>
References: <158130@nixpkgs.nixlore.dev> <158130.patch.7b43f18c51d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158130#discussion_r800099708
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyasn/default.nix b/pkgs/development/python-modules/pyasn/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +
> +  doCheck = false; # Tests require internet connection which wont work
> +
> +  meta = with lib; {
> +    description = "Offline IP address to Autonomous System Number lookup module";
> +    homepage = "https://github.com/hadiasghari/pyasn";
> +    license = "MIT";

```suggestion
    license = licenses.mit;
```
