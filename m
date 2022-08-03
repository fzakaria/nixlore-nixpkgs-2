From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Wed, 03 Aug 2022 20:47:26 +0000
Message-ID: <184779.rc937124586@nixpkgs.nixlore.dev>
In-Reply-To: <184779.rc937123482@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev> <184779.rc937123482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r937124586
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dirbuster/default.nix b/pkgs/tools/security/dirbuster/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    done
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Brute force directories and files names on web/application servers";
> +    homepage = "http://www.owasp.org/index.php/Category:OWASP_DirBuster_Project";

Cheers!
