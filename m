From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libplctag: init at v2.3.5
Date: Thu, 18 Mar 2021 23:06:49 +0000
Message-ID: <116552.rc597300186@nixpkgs.nixlore.dev>
In-Reply-To: <116552.patch.e1f5932aac0e@nixpkgs.nixlore.dev>
References: <116552@nixpkgs.nixlore.dev> <116552.patch.e1f5932aac0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116552#discussion_r597300186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplctag/default.nix b/pkgs/development/libraries/libplctag/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "libplctag";
> +  version = "2.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "libplctag";
> +    repo = "libpcltag";

```suggestion
    repo = "libplctag";
```
