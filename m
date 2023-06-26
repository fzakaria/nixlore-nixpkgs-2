From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Mon, 26 Jun 2023 15:05:41 +0000
Message-ID: <239349.rc1242347044@nixpkgs.nixlore.dev>
In-Reply-To: <239349.rc1239717231@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.rc1239717231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1242347044
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/inkscape/extensions/" "$out $pythonPath"
> +  '';
> +
> +  meta = with lib; {
> +    description = "An extension to drive Silhouette vinyl cutters (e.g. Cameo, Portrait, Curio series) from within inkscape.";
> +    homepage = "https://github.com/fablabnbg/inkscape-silhouette";
> +    license = licenses.gpl2;

This comment was marked 'resolved' but the license was not changed, right?
