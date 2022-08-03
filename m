From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirbuster: init at 1.0-RC1
Date: Wed, 03 Aug 2022 20:46:02 +0000
Message-ID: <184779.rc937123482@nixpkgs.nixlore.dev>
In-Reply-To: <184779@nixpkgs.nixlore.dev>
References: <184779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184779#discussion_r937123482
X-GitHub-Login: onny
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

The url doesn't work for me, maybe https://wiki.owasp.org/index.php/Category:OWASP_DirBuster_Project is the right one?
