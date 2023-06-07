From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Wed, 07 Jun 2023 14:15:12 +0000
Message-ID: <208350.rc1221678088@nixpkgs.nixlore.dev>
In-Reply-To: <208350.patch.1a8886c0ba86@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev> <208350.patch.1a8886c0ba86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#discussion_r1221678088
X-GitHub-Login: drupol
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

```suggestion
    hash = "sha256-cAaGX9BX27Z2GN583YmhagWsBIygVc0ZDkzbspM9OJw=";
```
