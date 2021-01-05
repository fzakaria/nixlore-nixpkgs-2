From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: init 2.4.39
Date: Tue, 05 Jan 2021 01:12:45 +0000
Message-ID: <108433.rc551660884@nixpkgs.nixlore.dev>
In-Reply-To: <108433.patch.ed92157b900b@nixpkgs.nixlore.dev>
References: <108433@nixpkgs.nixlore.dev> <108433.patch.ed92157b900b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108433#discussion_r551660884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bedops/default.nix b/pkgs/applications/science/biology/bedops/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      wrapProgram $f --prefix PATH : "$out/bin"
> +    done
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "suite of tools for addressing questions arising in genomics studies";
> +    homepage = "https://github.com/bedops/bedops";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
