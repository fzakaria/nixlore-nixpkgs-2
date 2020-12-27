From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-linux-client: init at unstable-2017-10-27
Date: Sun, 27 Dec 2020 17:15:42 +0000
Message-ID: <107450.rc549138240@nixpkgs.nixlore.dev>
In-Reply-To: <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
References: <107450@nixpkgs.nixlore.dev> <107450.patch.6c004c06876a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107450#discussion_r549138240
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/remarkable-linux-client/default.nix b/pkgs/applications/office/remarkable-linux-client/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    patchelf \
> +      --set-rpath \
> +      "$out/lib:${libsForQt512.karchive}/lib:${qtdeclarative}/lib:${qtsvg}/lib:${qtbase.out}/lib:${qtwebsockets}/lib:${libGLU}/lib:${stdenv.cc.cc.lib}/lib:${libGL}/lib" \
> +      "$out/bin/reMarkable"
> +  '';
> +  meta = with stdenv.lib; {
> +    description = "Linux client for interacting with reMarkable cloud";
> +    homepage = "https://remarkable.engineering";

maybe change to https://remarkablewiki.com/tips/client
https://remarkable.engineering is almost a stub that can only take you to 2 places
- https://remarkable.com/ tablet home page
- https://github.com/reMarkable org github (note that client app code doesn't seem to be there)
