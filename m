From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: fix cross-compile to windows
Date: Thu, 22 Apr 2021 00:33:03 +0000
Message-ID: <120076.rc617982158@nixpkgs.nixlore.dev>
In-Reply-To: <120076.patch.897c8e6982de@nixpkgs.nixlore.dev>
References: <120076@nixpkgs.nixlore.dev> <120076.patch.897c8e6982de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120076#discussion_r617982158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -4,6 +4,8 @@
>  
>  , alsaLib
>  , perl
> +
> +, withConplay ? !stdenv.targetPlatform.isWindows

```suggestion
, alsaLib
, perl
, withConplay ? !stdenv.targetPlatform.isWindows
```
