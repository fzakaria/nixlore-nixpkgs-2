From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: cleanup
Date: Tue, 17 Aug 2021 22:01:51 +0000
Message-ID: <134536.rc690753578@nixpkgs.nixlore.dev>
In-Reply-To: <134536.patch.cdb47007d53d@nixpkgs.nixlore.dev>
References: <134536@nixpkgs.nixlore.dev> <134536.patch.cdb47007d53d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134536#discussion_r690753578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
> @@ -16,14 +14,15 @@ stdenv.mkDerivation rec {
> [...]
> +    runHook postInstall
>    '';
>  
>    meta = with lib; {
>      description = "Yet another *nix distro fetching program, but less complex";
>      homepage = "https://github.com/q60/disfetch";
>      license = licenses.mit;
> -    platforms = platforms.all;

This should be kept to also build it on darwin.
