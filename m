From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelfed: init at 0.11.5, module, tests
Date: Thu, 22 Dec 2022 03:15:43 +0000
Message-ID: <207194.rc1055047454@nixpkgs.nixlore.dev>
In-Reply-To: <207194.patch.f341151cfa87@nixpkgs.nixlore.dev>
References: <207194@nixpkgs.nixlore.dev> <207194.patch.f341151cfa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207194#discussion_r1055047454
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/default.nix b/pkgs/servers/web-apps/pixelfed/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      ln -s ${dataDir}/bootstrap/cache $out/bootstrap/cache
> +      chmod +x $out/artisan
> +    '';
> +  });
> +
> +in package.override rec {
> +  pname = "pixelfed";
> +  version = "UNSTABLE-01-09-2022";

This doesn't line up with the version in the commit message, and even if it did, it's incorrect (should be `unstable-2022-09-01`).
