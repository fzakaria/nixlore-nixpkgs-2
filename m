From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 19 Mar 2021 09:59:38 +0000
Message-ID: <116826.rc597545325@nixpkgs.nixlore.dev>
In-Reply-To: <116826.r616232741@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.r616232741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r597545325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libftdi/1.x.nix b/pkgs/development/libraries/libftdi/1.x.nix
> @@ -1,47 +1,71 @@
> [...]
> +, libconfuse
> +, cppSupport ? true
> +, boost ? null
> +, pythonSupport ? true
> +, python3 ? null
> +, swig ? null
> +, docSupport ? true
> +, doxygen ? null

```suggestion
, boost
, pythonSupport ? true
, python3
, swig
, docSupport ? true
, doxygen
```
