From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Fri, 17 Sep 2021 18:47:56 +0000
Message-ID: <138028.rc711278849@nixpkgs.nixlore.dev>
In-Reply-To: <138028.patch.c776833f2067@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev> <138028.patch.c776833f2067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#discussion_r711278849
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23985,6 +23985,8 @@ with pkgs;
>  
>    keepass-otpkeyprov = callPackage ../applications/misc/keepass-plugins/otpkeyprov { };
>  
> +  kerbrute = python3Packages.callPackage ../tools/security/kerbrute { };

it's discouraged to pass the packageset, please use the interpret
```suggestion
  kerbrute = callPackage ../tools/security/kerbrute { };
```
