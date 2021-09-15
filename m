From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Wed, 15 Sep 2021 19:46:57 +0000
Message-ID: <138028.rc709522568@nixpkgs.nixlore.dev>
In-Reply-To: <138028.r755555461@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev> <138028.r755555461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#discussion_r709522568
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3978,6 +3978,8 @@ in {
>  
>    kerberos = callPackage ../development/python-modules/kerberos { };
>  
> +  kerbroute = callPackage ../tools/security/kerbrute { };

Should go to `development/python-modules/kerbrute`

```suggestion
  kerbroute = callPackage ../development/python-modules/kerbrute { };
```

and added to `all-packages.nix` with `toPythonApplication`.
