From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell-mommy: init at unstable-2023-03-08
Date: Mon, 22 May 2023 15:20:45 +0000
Message-ID: <233415.rc1200667193@nixpkgs.nixlore.dev>
In-Reply-To: <233415.patch.2ee92136dde9@nixpkgs.nixlore.dev>
References: <233415@nixpkgs.nixlore.dev> <233415.patch.2ee92136dde9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233415#discussion_r1200667193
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

I omitted `/commit/`. Will wait for an answer to license / maintainers first.
