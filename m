From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at v0.4.1
Date: Mon, 12 Oct 2020 13:31:07 +0000
Message-ID: <100333.rc503297649@nixpkgs.nixlore.dev>
In-Reply-To: <100333.patch.9de5bf446a55@nixpkgs.nixlore.dev>
References: <100333@nixpkgs.nixlore.dev> <100333.patch.9de5bf446a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100333#discussion_r503297649
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ugtrain/default.nix b/pkgs/tools/misc/ugtrain/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/ugtrain/ugtrain";
> +    description = "The Universal Elite Game Trainer for CLI (Linux game trainer research project)";
> +    maintainers = with maintainers; [ mtrsk ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

gpl3 is deprecated, consider using gpl3Only or gpl3Plus (https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206/3).
