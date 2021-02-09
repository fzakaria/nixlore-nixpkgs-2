From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tizonia-openmax-il: init at 0.22.0
Date: Tue, 09 Feb 2021 00:04:36 +0000
Message-ID: <98217.rc572464284@nixpkgs.nixlore.dev>
In-Reply-To: <98217.patch.64e753973f55@nixpkgs.nixlore.dev>
References: <98217@nixpkgs.nixlore.dev> <98217.patch.64e753973f55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98217#discussion_r572464284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/log4c/default.nix b/pkgs/development/libraries/log4c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A logging framework for C patterned after Apache log4j";
> +    longDescription = ''
> +      Log4c is a library of C for flexible logging to files, syslog and other
> +      destinations. It is modeled after the Log for Java library .
> +    '';
> +    homepage = "http://log4c.sourceforge.net/";
> +    license = licenses.lgpl21;

lgpl2Plus or lgpl2Only?
