From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 27 Apr 2022 09:41:13 +0000
Message-ID: <113317.rc859593809@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc859565128@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc859565128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r859593809
X-GitHub-Login: SuperSandro2000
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

> My understanding was, that with the GPL v2 you are entitled to use it also with a later version of the GPL. But I am not a license specialist.

If https://github.com/scrapper/postrunner/blob/master/lib/postrunner.rb#L8-L10 would mention or later. So gpl2Only is correct.

> I do not find any mentioning of GPL-2.0-only in the postrunner code

Only is defined by the absence of ``or at your option any later version``.
