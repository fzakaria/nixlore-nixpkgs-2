From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graudit: init at 3.4
Date: Mon, 01 Jan 2024 02:38:57 +0000
Message-ID: <196853.rc1438951950@nixpkgs.nixlore.dev>
In-Reply-To: <196853.patch.0f5b4e4fe986@nixpkgs.nixlore.dev>
References: <196853@nixpkgs.nixlore.dev> <196853.patch.0f5b4e4fe986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196853#discussion_r1438951950
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/graudit/default.nix b/pkgs/development/tools/analysis/graudit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      find potential security flaws in source code using the GNU
> +      utility grep.
> +    '';
> +    homepage = "https://github.com/wireghoul/graudit";
> +    changelog = "https://github.com/wireghoul/graudit/releases/tag/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.jaybosamiya ];
> +    platforms = platforms.all;

set mainProgram
