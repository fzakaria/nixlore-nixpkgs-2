From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 27 Apr 2022 09:39:01 +0000
Message-ID: <113317.rc859591830@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc859565128@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc859565128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r859591830
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/default.nix b/pkgs/applications/misc/postrunner/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    simple-execution = callPackage ./tests.nix { };
> +  };
> +
> +
> +  meta = with lib; {
> +    description = "PostRunner is an application to manage FIT files produced by Garmin products";
> +    homepage    = "https://github.com/scrapper/postrunner.git";
> +    license     = licenses.gpl2Plus;

My understanding was, that with the GPL v2 you are entitled to use it also with a later version of the GPL. But I am not a license specialist.

But on github pkgs/tools/text/unoconv/default.nix which has licenses.gpl2 points to same license GPL v20 as the gpl2only marked in pkgs/tools/typesetting/htmldoc/default.nix.

And in https://github.com/NixOS/nixpkgs/blob/master/lib/licenses.nix we have
``` 
 gpl2Only = {
    spdxId = "GPL-2.0-only";
    fullName = "GNU General Public License v2.0 only";
  };
```
I do not find any mentioning of GPL-2.0-only in the postrunner code
.
So I am confused. Do you now how can get a definitive answer?
