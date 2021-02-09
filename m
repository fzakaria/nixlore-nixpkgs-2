From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox/wrapper: clean up plugin related code
Date: Tue, 09 Feb 2021 09:27:05 +0000
Message-ID: <112491.rc572722140@nixpkgs.nixlore.dev>
In-Reply-To: <112491.patch.ac2e3ef2709c@nixpkgs.nixlore.dev>
References: <112491@nixpkgs.nixlore.dev> <112491.patch.ac2e3ef2709c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112491#discussion_r572722140
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -164,7 +143,25 @@ let
>        #                           #
>        #############################
>  
> -    in stdenv.mkDerivation {
> +      # TODO: remove this in the future

when do we want to remove this actually? after branch off (of 21.03) or the release after that maybe?
