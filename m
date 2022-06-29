From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gridsite package
Date: Wed, 29 Jun 2022 02:02:06 +0000
Message-ID: <179438.rc909133204@nixpkgs.nixlore.dev>
In-Reply-To: <179438.patch.60646178e513@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev> <179438.patch.60646178e513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438#discussion_r909133204
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gridsite/default.nix b/pkgs/misc/gridsite/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  '';
> +
> +  outputs = [ "out" "cgi" "lib" "dev" "doc" "man" ];
> +
> +  meta = with lib; {
> +    description = "Grid Security for the Web";
> +    longDescription = ''
> +      GridSite was originally a web application developed for managing and formatting the content of http://www.gridpp.ac.uk.

80-char limit, please.
