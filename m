From: "szucsitg" <szucsitg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Thu, 06 Jul 2023 06:15:06 +0000
Message-ID: <241689.rc1253982816@nixpkgs.nixlore.dev>
In-Reply-To: <241689.rc1253254769@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.rc1253254769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253982816
X-GitHub-Login: szucsitg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/scrypt/default.nix b/pkgs/development/php-packages/scrypt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  inherit version;
> +
> +  pname = "scrypt";
> +
> +  src = fetchFromGitHub {
> +    owner = "DomBlack";
> +    repo = "php-scrypt";
> +    rev = version;

thanks for the suggestion, changed it
