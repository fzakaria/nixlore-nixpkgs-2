From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] detekt: init at 1.22.0
Date: Sat, 10 Dec 2022 10:59:44 +0000
Message-ID: <205421.rc1045071200@nixpkgs.nixlore.dev>
In-Reply-To: <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev> <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421#discussion_r1045071200
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A static code analysis tool for Kotlin";
> +    homepage = "https://detekt.dev/";
> +    license = licenses.asl20;
> +    platforms = jre_headless.meta.platforms;
> +    maintainers = with maintainers; [ SubhrajyotiSen ];

Please add a changelog entry.
