From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sun, 31 Oct 2021 21:42:14 +0000
Message-ID: <142708.rc739880100@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.818b88aa9c4b@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.818b88aa9c4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r739880100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, python3

```suggestion
```

This is strictly forbidden in pythonPackages. Please list all the inputs that are under python3 and python3.pkgs.
