From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfm: init at 0.1
Date: Fri, 04 Jun 2021 20:18:09 +0000
Message-ID: <125217.rc645827308@nixpkgs.nixlore.dev>
In-Reply-To: <125217.patch.0ac0332ce878@nixpkgs.nixlore.dev>
References: <125217@nixpkgs.nixlore.dev> <125217.patch.0ac0332ce878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125217#discussion_r645827308
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfm/default.nix b/pkgs/applications/misc/sfm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Simple file manager";
> +    homepage = "https://github.com/afify/sfm";
> +    license = licenses.isc;
> +    platforms = platforms.unix;

You noted in the comment that it was built on `darwin` as well, can you add it to the `platforms`?
