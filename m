From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whitesur-kde: init at unstable-2023-08-15
Date: Mon, 21 Aug 2023 14:06:22 +0000
Message-ID: <247601.rc1300163232@nixpkgs.nixlore.dev>
In-Reply-To: <247601.rc1299318745@nixpkgs.nixlore.dev>
References: <247601@nixpkgs.nixlore.dev> <247601.rc1299318745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247601#discussion_r1300163232
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/doc
> +
> +    name= ./install.sh

@matthiasbeyer you did not say what you want to be changed. What is it?
