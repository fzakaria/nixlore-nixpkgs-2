From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 19 Mar 2021 17:27:38 +0000
Message-ID: <115121.rc597856320@nixpkgs.nixlore.dev>
In-Reply-To: <115121.rc587945242@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.rc587945242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r597856320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/harvid/default.nix b/pkgs/tools/video/harvid/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mv $out/usr/local/share $out/
> +    rm -r $out/usr
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Decodes still images from movie files and serves them via HTTP";

nixfmt is not the official formatter for nixpkgs and we do not have a ~80 line length limit. It is totally fine to not linebreak a 120 or even 240 character URL and in this example the line break only stretches the file instead of making it more reable.
