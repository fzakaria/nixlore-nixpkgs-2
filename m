From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk patch backports
Date: Fri, 13 May 2022 21:08:32 +0000
Message-ID: <172925.rc872840112@nixpkgs.nixlore.dev>
In-Reply-To: <172925.patch.5d15a099b94b@nixpkgs.nixlore.dev>
References: <172925@nixpkgs.nixlore.dev> <172925.patch.5d15a099b94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172925#discussion_r872840112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -77,6 +78,14 @@ stdenv.mkDerivation rec {
>      sha256 = "pXrNDkSCmBcA/fhllsdBPLYe9H915HR/2oCegjG42Ww=";
>    };
>  
> +  patchFlags = ["--binary"];

What is this for?
