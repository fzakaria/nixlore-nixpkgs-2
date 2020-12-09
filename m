From: "Xottab-DUTY" <Xottab-DUTY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: update package description
Date: Wed, 09 Dec 2020 21:17:18 +0000
Message-ID: <106439.rc539654098@nixpkgs.nixlore.dev>
In-Reply-To: <106439.rc539608470@nixpkgs.nixlore.dev>
References: <106439@nixpkgs.nixlore.dev> <106439.rc539608470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106439#discussion_r539654098
X-GitHub-Login: Xottab-DUTY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -66,7 +66,7 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = "X-Ray Engine 1.6 expansion. Original version was used in S.T.A.L.K.E.R.: Call of Pripyat";
> +    description = "Improved version of the X-Ray Engine, the game engine used in the world-famous S.T.A.L.K.E.R. game series by GSC Game World.";

Disagree on the dot. To me, a missing dot is grammatically rude. This is the end of the description and nothing will follow after it. So, it should end with the dot. It is not an IM chat, it is a package description!
Also missing dot does not correspond with the project's description.

But I can agree with you, if the's a good reason for removing the dot, eg. it looks ugly when you read the description in the terminal or in GUI, or, well, if all the packages don't have the dot in the end of the description...
