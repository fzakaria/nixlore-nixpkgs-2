From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libretranslate: init at 1.3.11
Date: Thu, 15 Jun 2023 06:14:39 +0000
Message-ID: <228563.rc1230484131@nixpkgs.nixlore.dev>
In-Reply-To: <228563.rc1230206306@nixpkgs.nixlore.dev>
References: <228563@nixpkgs.nixlore.dev> <228563.rc1230206306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228563#discussion_r1230484131
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libretranslate/default.nix b/pkgs/development/python-modules/libretranslate/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    repo = "LibreTranslate";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-S2J7kcoZFHOjVm2mb3TblWf9/FzkxZEB3h27BCaPYgY=";
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];

Done!
