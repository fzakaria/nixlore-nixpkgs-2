From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: init at 1.6.0
Date: Thu, 24 Aug 2023 17:50:00 +0000
Message-ID: <250640.rc1304677101@nixpkgs.nixlore.dev>
In-Reply-To: <250640.rc1304669474@nixpkgs.nixlore.dev>
References: <250640@nixpkgs.nixlore.dev> <250640.rc1304669474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250640#discussion_r1304677101
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parrot/default.nix b/pkgs/applications/audio/parrot/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A hassle-free Discord music bot";
> +    homepage = "https://github.com/aquelemiguel/parrot";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gerg-l ];
> +    platforms = lib.platforms.all;

TIL, thank you!
