From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.6.0 -> 0.11.0
Date: Wed, 19 Jul 2023 08:33:49 +0000
Message-ID: <244122.rc1267740116@nixpkgs.nixlore.dev>
In-Reply-To: <244122.patch.2b1d01d4553e@nixpkgs.nixlore.dev>
References: <244122@nixpkgs.nixlore.dev> <244122.patch.2b1d01d4553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244122#discussion_r1267740116
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19651,7 +19651,7 @@ with pkgs;
>    rufo = callPackage ../development/tools/rufo { };
>  
>    rye = callPackage ../development/tools/rye {

```suggestion
  rye = darwin.apple_sdk_11_0.callPackage ../development/tools/rye {
    inherit (darwin.apple_sdk_11_0) Libsystem;
```
