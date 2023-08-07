From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conjure: init at 0.1.2
Date: Mon, 07 Aug 2023 15:12:10 +0000
Message-ID: <247536.rc1286023952@nixpkgs.nixlore.dev>
In-Reply-To: <247536.rc1285697034@nixpkgs.nixlore.dev>
References: <247536@nixpkgs.nixlore.dev> <247536.rc1285697034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247536#discussion_r1286023952
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/conjure/default.nix b/pkgs/applications/graphics/conjure/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "Magically transform your images with Conjure";

I fixed it
