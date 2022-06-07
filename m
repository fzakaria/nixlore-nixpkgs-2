From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Tue, 07 Jun 2022 02:42:53 +0000
Message-ID: <176565.rc890716681@nixpkgs.nixlore.dev>
In-Reply-To: <176565.rc890641117@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.rc890641117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r890716681
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      sha256 = "1hl2qn7402ia03kjkblj4q4wfypxkil99sivsyk2vrnwwpdp4nzx";
> +    };
> +    #sourceRoot = "${pname}-${version}/Quake";
> +
> +    makefile = "Makefile";
> +
> +    installPhase = ''
> +      runHook preInstall

I personally prefer to keep it.
