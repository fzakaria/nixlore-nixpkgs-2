From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockpy: init at 5.0.0
Date: Wed, 24 Mar 2021 11:18:30 +0000
Message-ID: <117406.rc600386287@nixpkgs.nixlore.dev>
In-Reply-To: <117406.patch.d26c90552786@nixpkgs.nixlore.dev>
References: <117406@nixpkgs.nixlore.dev> <117406.patch.d26c90552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117406#discussion_r600386287
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5717,6 +5717,8 @@ in
>  
>    knockknock = callPackage ../tools/security/knockknock { };
>  
> +  knockpy = python3Packages.callPackage ../tools/security/knockpy { };

```suggestion
  knockpy = callPackage ../tools/security/knockpy { };
```
