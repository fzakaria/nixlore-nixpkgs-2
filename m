From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Thu, 06 Apr 2023 09:57:10 +0000
Message-ID: <223712.rc1159569192@nixpkgs.nixlore.dev>
In-Reply-To: <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev> <223712.patch.7432b75233b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#discussion_r1159569192
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32898,6 +32898,8 @@ with pkgs;
>  
>    pwdsafety = callPackage ../tools/security/pwdsafety { };
>  
> +  pyrosimple = callPackage ../applications/networking/p2p/pyrosimple { };

```suggestion
  pyrosimple = python3Packages.callPackage ../applications/networking/p2p/pyrosimple { };
```
