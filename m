From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Tue, 07 Jun 2022 08:03:36 +0000
Message-ID: <176565.rc890892219@nixpkgs.nixlore.dev>
In-Reply-To: <176565.rc890641488@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.rc890641488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r890892219
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    #sourceRoot = "${pname}-${version}/Quake";
> +
> +    makefile = "Makefile";
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/bin
> +      cp gmqcc $out/bin

@lucasew do I need to set any _specific_ permissions for this?
