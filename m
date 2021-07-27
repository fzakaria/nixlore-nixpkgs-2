From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecwolf: init at 1.3.3
Date: Tue, 27 Jul 2021 20:18:46 +0000
Message-ID: <131593.rc677770102@nixpkgs.nixlore.dev>
In-Reply-To: <131593.patch.de9913708c01@nixpkgs.nixlore.dev>
References: <131593@nixpkgs.nixlore.dev> <131593.patch.de9913708c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131593#discussion_r677770102
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ecwolf/default.nix b/pkgs/games/ecwolf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Enhanched SDL-based port of Wolfenstein 3D for various platforms";
> +    homepage = "https://maniacsvault.net/ecwolf/";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ sander ];
> +    # Darwin is untested (supported by upstream)
> +    platforms = platforms.all;

@OfBorg [says](https://logs.nix.ci/?key=nixos/nixpkgs.131593&attempt_id=79ebfd6c-4bf9-4622-a734-93050bdff1d2) that it doesn't build on darwin as it is, so maybe we should not encumber Hydra by these repeatedly failing builds and disable them instead?  (unless someone wants to fix the build)
