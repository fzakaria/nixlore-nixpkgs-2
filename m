From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqldef: init at 0.12.7
Date: Mon, 18 Jul 2022 11:00:14 +0000
Message-ID: <158959.rc923234438@nixpkgs.nixlore.dev>
In-Reply-To: <158959.patch.2e6e25448f66@nixpkgs.nixlore.dev>
References: <158959@nixpkgs.nixlore.dev> <158959.patch.2e6e25448f66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158959#discussion_r923234438
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqldef/default.nix b/pkgs/development/tools/sqldef/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Idempotent SQL schema management tool";
> +    license = licenses.mit;
> +    homepage = "https://github.com/k0kubun/sqldef";
> +    maintainers = with maintainers; [ kgtkr ];
> +    platforms = platforms.unix;

nix defaults to platforms.unix so this line is redundant.
