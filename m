From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystalline: init at 0.9.0
Date: Tue, 20 Jun 2023 15:57:58 +0000
Message-ID: <238775.rc1235481529@nixpkgs.nixlore.dev>
In-Reply-To: <238775.rc1235452255@nixpkgs.nixlore.dev>
References: <238775@nixpkgs.nixlore.dev> <238775.rc1235452255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238775#discussion_r1235481529
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    }'
> +  '';
> +
> +  meta = with lib; {
> +    description = "A Language Server Protocol implementation for Crystal";
> +    homepage = "https://github.com/elbywan/crystalline";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ donovanglover ];

it does that sometimes also failes to build if for example upstream allready has the package.
