From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: add basic tests
Date: Wed, 28 Jun 2023 01:15:48 +0000
Message-ID: <232159.rc1244547186@nixpkgs.nixlore.dev>
In-Reply-To: <232159.rc1243586042@nixpkgs.nixlore.dev>
References: <232159@nixpkgs.nixlore.dev> <232159.rc1243586042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232159#discussion_r1244547186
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
> +  nativeBuildInputs = [ craftos-pc grep ];

Ah, whoops. I'll fix this when there's a new release.
