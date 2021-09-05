From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.4pre20210802_47e96bb -> 2.4pre20210908_3c56f62
Date: Sun, 05 Sep 2021 18:14:15 +0000
Message-ID: <136463.rc702458783@nixpkgs.nixlore.dev>
In-Reply-To: <136463.patch.04b552c32312@nixpkgs.nixlore.dev>
References: <136463@nixpkgs.nixlore.dev> <136463.patch.04b552c32312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136463#discussion_r702458783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -234,13 +234,13 @@ in rec {
>    nixUnstable = lib.lowPrio (callPackage common rec {
>      pname = "nix";
>      version = "2.4${suffix}";
> -    suffix = "pre20210802_47e96bb";
> +    suffix = "pre20210902_77ca5e9";

```suggestion
    suffix = "pre20210902_${lib.substring 0 7 src.rev}";
```
see https://github.com/NixOS/nixpkgs/pull/136271/files#diff-b94b72b12e07bed8c4a3b4c50242499d5efb1e32797426d319574fd613bc07aeR243
