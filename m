From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: 1.15.1 -> 1.15.2
Date: Tue, 01 Aug 2023 15:04:25 +0000
Message-ID: <246561.rc1280781843@nixpkgs.nixlore.dev>
In-Reply-To: <246561.patch.cdb420d245c4@nixpkgs.nixlore.dev>
References: <246561@nixpkgs.nixlore.dev> <246561.patch.cdb420d245c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246561#discussion_r1280781843
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/foot/default.nix b/pkgs/applications/terminal-emulators/foot/default.nix
> @@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
>      owner = "dnkl";
>      repo = "foot";
>      rev = version;
> -    hash = "sha256-YCwmPSn+XtF7HkMOFJft7j/2vr+8UE59yu/iGZ1dT8A=";
> +    hash = "sha256:1iz9l01fpryc335pb0c3qi67fmmfplizv5pbc9s578mxl5j9dxg4";
>    };
>  
>    patches = [

you have to remove the patch since it is now merged upstream
