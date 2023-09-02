From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Sat, 02 Sep 2023 08:57:43 +0000
Message-ID: <208350.rc1313784350@nixpkgs.nixlore.dev>
In-Reply-To: <208350.rc1221678088@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev> <208350.rc1221678088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#discussion_r1313784350
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/code-maat/default.nix b/pkgs/development/tools/code-maat/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "code-maat";
> +  version = "1.0.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/adamtornhill/code-maat/releases/download/v${version}/code-maat-${version}-standalone.jar";
> +    sha256 = "sha256-cAaGX9BX27Z2GN583YmhagWsBIygVc0ZDkzbspM9OJw=";

Done

Out of curiosity, what is the rationale for this change?
