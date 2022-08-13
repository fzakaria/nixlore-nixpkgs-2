From: "florentc" <florentc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplus18: init at 1.8.0
Date: Sat, 13 Aug 2022 22:48:08 +0000
Message-ID: <185499.rc945205482@nixpkgs.nixlore.dev>
In-Reply-To: <185499.patch.9269d5823d1b@nixpkgs.nixlore.dev>
References: <185499@nixpkgs.nixlore.dev> <185499.patch.9269d5823d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185499#discussion_r945205482
X-GitHub-Login: florentc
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

Do you want to add yourself as a maintainer?
