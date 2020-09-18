From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orocos-kdl: init at 1.4.0
Date: Fri, 18 Sep 2020 17:24:01 +0000
Message-ID: <97998.rc491089448@nixpkgs.nixlore.dev>
In-Reply-To: <97998.patch.a4deb66daed9@nixpkgs.nixlore.dev>
References: <97998@nixpkgs.nixlore.dev> <97998.patch.a4deb66daed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97998#discussion_r491089448
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4976,6 +4976,8 @@ in {
>  
>    pyjwt = callPackage ../development/python-modules/pyjwt { };
>  
> +  pykdl = callPackage ../development/python-modules/pykdl { };

```suggestion
  pykdl = toPythonModules (callPackage ../development/python-modules/pykdl { });
```
