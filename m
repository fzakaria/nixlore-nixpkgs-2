From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: enable path guiding support; openpgl: init at 0.5.0
Date: Sat, 23 Sep 2023 04:18:59 +0000
Message-ID: <256760.rc1334917634@nixpkgs.nixlore.dev>
In-Reply-To: <256760@nixpkgs.nixlore.dev>
References: <256760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256760#discussion_r1334917634
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24560,6 +24560,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) PCSC;
>    };
>  
> +  openpgl = callPackage ../development/libraries/openpgl { };

```suggestion
  openpgl = callPackage ../development/libraries/openpgl {
    tbb = tbb_2021_8;
  };
```
