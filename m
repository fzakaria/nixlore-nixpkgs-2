From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update liblinphone and dependencies
Date: Thu, 18 Mar 2021 20:40:20 +0000
Message-ID: <116768.rc597226944@nixpkgs.nixlore.dev>
In-Reply-To: <116768.patch.fc31e95415eb@nixpkgs.nixlore.dev>
References: <116768@nixpkgs.nixlore.dev> <116768.patch.fc31e95415eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116768#discussion_r597226944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bzrtp/default.nix b/pkgs/development/libraries/bzrtp/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "bzrtp";
> -  version = "4.4.9";
> +  version = "4.4.34";
>  
>    src = fetchFromGitLab {
>      domain = "gitlab.linphone.org";

You missed updating the hash.
