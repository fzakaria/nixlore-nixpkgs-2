From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplus18: init at 1.8.0
Date: Mon, 26 Jun 2023 15:48:25 +0000
Message-ID: <185499.rc1242402746@nixpkgs.nixlore.dev>
In-Reply-To: <185499.rc945205482@nixpkgs.nixlore.dev>
References: <185499@nixpkgs.nixlore.dev> <185499.rc945205482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185499#discussion_r1242402746
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/tlaplus18.nix b/pkgs/applications/science/logic/tlaplus/tlaplus18.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = {
> +    description = "An algorithm specification language with model checking tools";
> +    homepage    = "http://lamport.azurewebsites.net/tla/tla.html";
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    license     = lib.licenses.mit;
> +    platforms   = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ florentc thoughtpolice ];

I would love if you add you self as maintainer :heart:
