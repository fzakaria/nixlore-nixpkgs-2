From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Tue, 06 Jul 2021 15:48:21 +0000
Message-ID: <129388.rc664677696@nixpkgs.nixlore.dev>
In-Reply-To: <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.patch.f2673bf0509f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r664677696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      ${mkWrapper "clang"}
> +      ${mkWrapper "clang++"}
> +    '';
> +
> +  buildInputs = [ openssl ];
> +
> +  nativeBuildInputs = [
> +    gcc10

Can we use gccStdenv instead?
