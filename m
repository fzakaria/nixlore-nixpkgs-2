From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Thu, 16 Sep 2021 18:49:52 +0000
Message-ID: <138064.rc710387194@nixpkgs.nixlore.dev>
In-Reply-To: <138064.patch.d687093e669d@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev> <138064.patch.d687093e669d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#discussion_r710387194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kImageAnnotator/default.nix b/pkgs/development/libraries/kImageAnnotator/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    kColorPicker
> +    qtbase
> +    qtsvg
> +    qttranslations

all buildInputs
