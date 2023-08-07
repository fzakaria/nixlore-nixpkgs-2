From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conjure: init at 0.1.2
Date: Mon, 07 Aug 2023 10:41:54 +0000
Message-ID: <247536.rc1285697034@nixpkgs.nixlore.dev>
In-Reply-To: <247536.patch.e099e0185b81@nixpkgs.nixlore.dev>
References: <247536@nixpkgs.nixlore.dev> <247536.patch.e099e0185b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247536#discussion_r1285697034
X-GitHub-Login: bjornfor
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

Remove "with Conjure" from description to not repeat the package name?
