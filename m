From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/silhouette: init at 1.28
Date: Fri, 23 Jun 2023 11:37:17 +0000
Message-ID: <239349.rc1239713787@nixpkgs.nixlore.dev>
In-Reply-To: <239349.patch.3fffe22f0fd2@nixpkgs.nixlore.dev>
References: <239349@nixpkgs.nixlore.dev> <239349.patch.3fffe22f0fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239349#discussion_r1239713787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix b/pkgs/applications/graphics/inkscape/extensions/silhouette/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  launch-sendto_silhouette = writeScript "sendto_silhouette.sh" ''
> +    cd $(dirname $0)
> +    ./sendto_silhouette.py "$@"
> +  '';
> +  launch-silhouette_multi = writeScript "silhouette_multi.sh" ''
> +    cd $(dirname $0)
> +    ./silhouette_multi.py "$@"
> +  '';

Could you add a comment why this is necessary? If using the original `.py` files with shell does not work for some reason.
