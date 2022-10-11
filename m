From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-otr: init at 2.0.1
Date: Tue, 11 Oct 2022 21:14:46 +0000
Message-ID: <188015.rc992784660@nixpkgs.nixlore.dev>
In-Reply-To: <188015.patch.86f70adbade9@nixpkgs.nixlore.dev>
References: <188015@nixpkgs.nixlore.dev> <188015.patch.86f70adbade9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188015#discussion_r992784660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8710,6 +8710,8 @@ in {
>  
>    python3-openid = callPackage ../development/python-modules/python3-openid { };
>  
> +  python3-otr = callPackage ../development/python-modules/python3-otr { };

```suggestion
  otr = callPackage ../development/python-modules/otr { };
```
otr is free and matches the package name https://github.com/AGProjects/python3-otr/blob/master/setup.py#L32
