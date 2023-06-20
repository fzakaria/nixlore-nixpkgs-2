From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 20 Jun 2023 16:09:07 +0000
Message-ID: <238777.rc1235494633@nixpkgs.nixlore.dev>
In-Reply-To: <238777.r1488498390@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.r1488498390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1235494633
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/esdm/default.nix b/pkgs/applications/misc/esdm/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    cp -r ../addon/linux_esdm_es/*.patch $out/addon/linux_esdm_es/
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.chronox.de/esdm.html";
> +    description = "Entropy Source and DRNG Manager in user space";
> +    license = [ lib.licenses.gpl2Only lib.licenses.bsd3 ];
> +    platforms = lib.platforms.all;

Does this really run on all platforms? It seems like this is something that only works on Linux.
