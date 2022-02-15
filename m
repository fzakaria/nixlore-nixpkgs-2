From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnote: init at 0.3.4
Date: Tue, 15 Feb 2022 21:42:37 +0000
Message-ID: <156699.rc807340120@nixpkgs.nixlore.dev>
In-Reply-To: <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
References: <156699@nixpkgs.nixlore.dev> <156699.patch.fe350bee92ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156699#discussion_r807340120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    repo = "rnote";
> +    rev = "v${version}";
> +    sha256 = "5g5SQJc5aopYxtHNP5T85TtcazovrveUCnMhJ90p2t4=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}-cargo";

There's not really a need for the suffix cause `-vendor` is added automatically, but it's up to you.
