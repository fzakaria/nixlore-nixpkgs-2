From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zthrottle: init
Date: Sat, 29 May 2021 13:03:37 +0000
Message-ID: <124523.rc641936212@nixpkgs.nixlore.dev>
In-Reply-To: <124523.rc640231672@nixpkgs.nixlore.dev>
References: <124523@nixpkgs.nixlore.dev> <124523.rc640231672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124523#discussion_r641936212
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zthrottle/default.nix b/pkgs/tools/misc/zthrottle/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    install -D zthrottle $out/bin/zthrottle
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "A program that throttles a pipeline, only letting a line through at most every $1 seconds.";

Oh I see! Will note for future PRs.
