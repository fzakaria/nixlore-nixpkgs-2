From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gridsite package
Date: Wed, 29 Jun 2022 23:29:00 +0000
Message-ID: <179438.rc910487186@nixpkgs.nixlore.dev>
In-Reply-To: <179438.rc909133204@nixpkgs.nixlore.dev>
References: <179438@nixpkgs.nixlore.dev> <179438.rc909133204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179438#discussion_r910487186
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

```
longDescription is completely optional, however you are implementing it nonetheless. "Personal preferences" is not a good reason to be passive-agressive, isn't it?

On the other hand it is clearly visible that your personal preference of very long lines unnecessarily complicates the reading. 

Indeed, GitHub web interface shows a horizontal bar on your code because of your "personal preference". Therefore, my suggestion is not baseless. But frak it, do as you wish.

```
