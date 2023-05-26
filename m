From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell-mommy: init at unstable-2023-03-08
Date: Fri, 26 May 2023 21:10:43 +0000
Message-ID: <233415.rc1207356038@nixpkgs.nixlore.dev>
In-Reply-To: <233415.rc1200667193@nixpkgs.nixlore.dev>
References: <233415@nixpkgs.nixlore.dev> <233415.rc1200667193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233415#discussion_r1207356038
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shell-mommy/default.nix b/pkgs/tools/misc/shell-mommy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    install -Dt $out/bin shell-mommy.sh
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sudofox/shell-mommy/commit/";

Meh. Did it anyway.
