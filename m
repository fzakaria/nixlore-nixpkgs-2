From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] auditwheel: init at 4.0.0
Date: Wed, 12 May 2021 11:33:43 +0000
Message-ID: <122607.rc630959138@nixpkgs.nixlore.dev>
In-Reply-To: <122607.patch.f33b7e4cc7ba@nixpkgs.nixlore.dev>
References: <122607@nixpkgs.nixlore.dev> <122607.patch.f33b7e4cc7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122607#discussion_r630959138
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -804,6 +804,8 @@ in
>  
>    albert = libsForQt5.callPackage ../applications/misc/albert {};
>  
> +  auditwheel = python3Packages.callPackage ../tools/package-management/auditwheel { };

```suggestion
  auditwheel = callPackage ../tools/package-management/auditwheel { };
```
