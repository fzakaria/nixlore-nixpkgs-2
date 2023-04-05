From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] promexplorer: init at 0.0.3
Date: Wed, 05 Apr 2023 20:43:49 +0000
Message-ID: <224854.rc1159005472@nixpkgs.nixlore.dev>
In-Reply-To: <224854.patch.0a02190f4bc8@nixpkgs.nixlore.dev>
References: <224854@nixpkgs.nixlore.dev> <224854.patch.0a02190f4bc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224854#discussion_r1159005472
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10357,6 +10357,8 @@ with pkgs;
>  
>    pnmixer = callPackage ../tools/audio/pnmixer { };
>  
> +  promexplorer = callPackage ../tools/misc/promexplorer { };

```suggestion
  promexplorer = callPackage ../tools/misc/promexplorer {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
