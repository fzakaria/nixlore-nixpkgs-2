From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpsxdec: init at 1.05
Date: Wed, 03 Nov 2021 16:02:49 +0000
Message-ID: <144454.rc742095913@nixpkgs.nixlore.dev>
In-Reply-To: <144454.patch.b56089454542@nixpkgs.nixlore.dev>
References: <144454@nixpkgs.nixlore.dev> <144454.patch.b56089454542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144454#discussion_r742095913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/jpsxdec/default.nix b/pkgs/tools/games/jpsxdec/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    inherit description;
> +    homepage = "http://jpsxdec.blogspot.com/";
> +    platforms = platforms.all;
> +    license = {
> +      url = "https://raw.githubusercontent.com/m35/jpsxdec/readme/.github/LICENSE.md";

free or unfree?
