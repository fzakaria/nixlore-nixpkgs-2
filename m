From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Tue, 11 Jul 2023 16:38:23 +0000
Message-ID: <242534.rc1259993146@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1259657011@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1259657011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1259993146
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      --suffix PATH : ${lib.makeBinPath [xdg-utils]} \
> +      --prefix LD_LIBRARY_PATH : ${finalAttrs.rpath}
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Six Degrees of Domain Admin";

Completely agreed, is this good enough ?
> Active Directory reconnaissance and attack path management tool
