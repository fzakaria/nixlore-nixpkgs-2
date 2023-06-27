From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: add basic tests
Date: Tue, 27 Jun 2023 11:30:47 +0000
Message-ID: <232159.rc1243586042@nixpkgs.nixlore.dev>
In-Reply-To: <232159.patch.9cdeb84cd97c@nixpkgs.nixlore.dev>
References: <232159@nixpkgs.nixlore.dev> <232159.patch.9cdeb84cd97c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232159#discussion_r1243586042
X-GitHub-Login: SuperSandro2000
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

I just noticed: gnugrep should already be opart of stdenv.
