From: "aldoborrero" <aldoborrero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-bat: init at unstable-2022-11-10
Date: Sun, 08 Oct 2023 00:09:03 +0000
Message-ID: <259511.rc1349600550@nixpkgs.nixlore.dev>
In-Reply-To: <259511.patch.b1abc21cbfe8@nixpkgs.nixlore.dev>
References: <259511@nixpkgs.nixlore.dev> <259511.patch.b1abc21cbfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259511#discussion_r1349600550
X-GitHub-Login: aldoborrero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-bat/default.nix b/pkgs/data/themes/catppuccin-bat/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Soothing pastel theme for bat";
> +    homepage = "https://github.com/catppuccin/bat";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    maintainers = [ ];

Why not add yourself to the maintainers list?  @khaneliman khaneliman
