From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.14 -> 2.15.1
Date: Wed, 09 Jun 2021 13:24:28 +0000
Message-ID: <126232.rc648297764@nixpkgs.nixlore.dev>
In-Reply-To: <126232.patch.f0b227212496@nixpkgs.nixlore.dev>
References: <126232@nixpkgs.nixlore.dev> <126232.patch.f0b227212496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126232#discussion_r648297764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
> @@ -49,7 +51,7 @@ stdenv.mkDerivation rec {
>      INSTALLDIR=$out/bin make install
>  
>      installManPage fossil.1
> -    installShellCompletion --name fossil.bash tools/fossil-autocomplete.bash
> +    installShellCompletion --name fossil.bbash tools/fossil-autocomplete.bash

You are sure about this change?
