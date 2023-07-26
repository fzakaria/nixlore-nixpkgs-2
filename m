From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Wed, 26 Jul 2023 18:12:58 +0000
Message-ID: <242534.rc1275329784@nixpkgs.nixlore.dev>
In-Reply-To: <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.patch.edc88c9d01b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1275329784
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +      --suffix PATH : ${lib.makeBinPath [xdg-utils]} \
> +      --append-flags "--in-process-gpu" # fix for sandbox issues
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Active Directory reconnaissance and attack path management tool";

This should indicate binary provenance instead of source provenance.
