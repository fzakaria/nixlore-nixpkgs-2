From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borg-sans-mono: init at 0.2.0
Date: Wed, 16 Mar 2022 13:48:08 +0000
Message-ID: <164177.rc828030504@nixpkgs.nixlore.dev>
In-Reply-To: <164177.rc827994134@nixpkgs.nixlore.dev>
References: <164177@nixpkgs.nixlore.dev> <164177.rc827994134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164177#discussion_r828030504
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/borg-sans-mono/default.nix b/pkgs/data/fonts/borg-sans-mono/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +let
> +  pname = "borg-sans-mono";
> +  version = "0.2.0";
> +in
> +fetchzip {
> +  name = "${pname}-${version}";
> +
> +  url = "https://github.com/marnen/borg-sans-mono/files/107663/BorgSansMono.ttf.zip";

Thx for the review, I agree this sucks
Gimme me 5 minutes and I gonna fix this.
