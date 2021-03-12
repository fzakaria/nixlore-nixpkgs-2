From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.cssutils: 2.0.0 -> 2.2.0
Date: Fri, 12 Mar 2021 20:37:48 +0000
Message-ID: <116082.rc593435908@nixpkgs.nixlore.dev>
In-Reply-To: <116082.patch.f7c509ebe9d0@nixpkgs.nixlore.dev>
References: <116082@nixpkgs.nixlore.dev> <116082.patch.f7c509ebe9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116082#discussion_r593435908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cssutils/default.nix b/pkgs/development/python-modules/cssutils/default.nix
> @@ -1,29 +1,43 @@
> [...]
>      inherit pname version;
> -    sha256 = "984b5dbe3a2a0483d7cb131609a17f4cbaa34dda306c419924858a88588fed7c";
> +    sha256 = "5bef59f6b59bdccbea8e36cb292d2be1b6be1b485fc4a9f5886616f19eb31aaf";
>    };
>  
> +  nativeBuildInputs = [
> +    setuptools-scm
> +    toml

toml can be removed here since [`4b7e688` (#115349)](https://github.com/NixOS/nixpkgs/pull/115349/commits/4b7e688d10da67ac786c78f070fbd13f482a32a3) which is currently only in staging.
