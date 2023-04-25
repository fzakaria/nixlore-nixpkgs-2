From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtest: 1.12.1 -> 1.13.0
Date: Tue, 25 Apr 2023 23:13:57 +0000
Message-ID: <228209.rc1177150148@nixpkgs.nixlore.dev>
In-Reply-To: <228209.patch.2bb0f80dad46@nixpkgs.nixlore.dev>
References: <228209@nixpkgs.nixlore.dev> <228209.patch.2bb0f80dad46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228209#discussion_r1177150148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtest/default.nix b/pkgs/development/libraries/gtest/default.nix
> @@ -8,15 +8,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gtest";
> -  version = "1.12.1";
> +  version = "v1.13.0";

```suggestion
  version = "1.13.0";
```
