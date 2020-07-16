From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Thu, 16 Jul 2020 02:54:20 +0000
Message-ID: <93196.rc455479060@nixpkgs.nixlore.dev>
In-Reply-To: <93196.patch.88613862a589@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.patch.88613862a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r455479060
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -35,29 +36,29 @@ let
> [...]
> +  buildInputs = [ libgpgerror libassuan libcap libsecret texinfo]
>      ++ concatMap(f: flavorInfo.${f}.buildInputs or []) enabledFlavors;
>  
>    dontWrapGApps = true;
>    dontWrapQtApps = true;
>  
>    patches = [
> -    ./autoconf-ar.patch

You would also need to delete the file.
