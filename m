From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.auditok: init at 0.1.5
Date: Fri, 01 Sep 2023 07:28:59 +0000
Message-ID: <252715.rc1312673665@nixpkgs.nixlore.dev>
In-Reply-To: <252715.patch.eff3e2b8637f@nixpkgs.nixlore.dev>
References: <252715@nixpkgs.nixlore.dev> <252715.patch.eff3e2b8637f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252715#discussion_r1312673665
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -852,6 +852,8 @@ self: super: with self; {
>      inherit (pkgs.darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreServices;
>    };
>  
> +  auditok_0_1_5 = callPackage ../development/python-modules/auditok_0_1_5 { };

`ffsubsync` can use an override to get 0.1.5 as it's more a tool than a module. 

```suggestion
  auditok = callPackage ../development/python-modules/auditok { };
```
