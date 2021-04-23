From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallgen: init at unstable-2021-02-21
Date: Fri, 23 Apr 2021 14:39:02 +0000
Message-ID: <120340.rc619273289@nixpkgs.nixlore.dev>
In-Reply-To: <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
References: <120340@nixpkgs.nixlore.dev> <120340.patch.64f937fa2af1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120340#discussion_r619273289
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30623,6 +30623,8 @@ in
>  
>    wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
>  
> +  wallgen = callPackage ../applications/misc/wallgen { };

```suggestion
  wallgen = pythonPackages.callPackage ../applications/misc/wallgen { };
```
