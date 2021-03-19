From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update liblinphone and dependencies
Date: Fri, 19 Mar 2021 05:46:58 +0000
Message-ID: <116768.rc597421030@nixpkgs.nixlore.dev>
In-Reply-To: <116768.rc597226944@nixpkgs.nixlore.dev>
References: <116768@nixpkgs.nixlore.dev> <116768.rc597226944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116768#discussion_r597421030
X-GitHub-Login: jluttine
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

Well spotted! But, actually, I didn't.. The tags just seem to point to the same commit. :open_mouth: 

https://gitlab.linphone.org/BC/public/bzrtp/-/tags

And it looks like there really hasn't been many commits even though the tag has been bumped a lot:

https://gitlab.linphone.org/BC/public/bzrtp/-/commits/master/

So, I suppose they (Linphone) just tag all the projects so that their versions are in sync even if some projects haven't had any changes they want to release yet. Or that's my interpretation. Weird.
