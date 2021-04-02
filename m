From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ydotool: 0.1.8 -> 2021-01-20
Date: Fri, 02 Apr 2021 23:59:31 +0000
Message-ID: <118364.rc606515382@nixpkgs.nixlore.dev>
In-Reply-To: <118364.patch.584490f6809d@nixpkgs.nixlore.dev>
References: <118364@nixpkgs.nixlore.dev> <118364.patch.584490f6809d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118364#discussion_r606515382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuinputplus/default.nix b/pkgs/development/libraries/libuinputplus/default.nix
> @@ -1,14 +1,20 @@
> [...]
> -
> +let
> +  version = "2021-04-02";
> +in
>  stdenv.mkDerivation rec {
>    pname = "libuinputplus";
> -  version = "2019-10-01";
> +  inherit version;

```suggestion
  version = "unstable-2021-04-02";
```
