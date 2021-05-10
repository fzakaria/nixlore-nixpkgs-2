From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycflow2dot: init at 0.2.3
Date: Mon, 10 May 2021 22:46:04 +0000
Message-ID: <122307.rc629730313@nixpkgs.nixlore.dev>
In-Reply-To: <122307.patch.6f495af1996a@nixpkgs.nixlore.dev>
References: <122307@nixpkgs.nixlore.dev> <122307.patch.6f495af1996a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122307#discussion_r629730313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7794,6 +7794,8 @@ in
>  
>    pycangjie = pythonPackages.pycangjie;
>  
> +  pycflow2dot = python.pkgs.pycflow2dot;

```suggestion
  pycflow2dot =  with python3Packages; toPythonApplication pycflow2dot;
```
