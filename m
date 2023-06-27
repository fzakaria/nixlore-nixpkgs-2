From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: add basic tests
Date: Tue, 27 Jun 2023 00:34:40 +0000
Message-ID: <232159.rc1242990485@nixpkgs.nixlore.dev>
In-Reply-To: <232159.rc1200960487@nixpkgs.nixlore.dev>
References: <232159@nixpkgs.nixlore.dev> <232159.rc1200960487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232159#discussion_r1242990485
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/test-eval-hello-world/default.nix b/pkgs/applications/emulators/craftos-pc/test-eval-hello-world/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +, craftos-pc
> +, grep
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "craftos-pc-test-eval-hello-world";
> +  meta.timeout = 60;
> +  nativeBuildInputs = [ craftos-pc grep ]

Fixed in latest push.
