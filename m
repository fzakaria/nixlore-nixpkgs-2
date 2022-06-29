From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gridsite package
Date: Wed, 29 Jun 2022 13:55:05 +0000
Message-ID: <179438.rc909666962@nixpkgs.nixlore.dev>
In-Reply-To: <179438.rc909133204@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev> <179438.rc909133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438#discussion_r909666962
X-GitHub-Login: D4ndellion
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

We do not have a policy for 80 char limits afaik. Please avoid using the review process for personal preferences like this.
