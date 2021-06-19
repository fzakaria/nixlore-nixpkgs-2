From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_mangohud:_0.6.1_=E2=86=92_0.6.3?=
Date: Sat, 19 Jun 2021 20:56:15 +0000
Message-ID: <127469.rc654839307@nixpkgs.nixlore.dev>
In-Reply-To: <127469.patch.0bf03aee8985@nixpkgs.nixlore.dev>
References: <127469@nixpkgs.nixlore.dev> <127469.patch.0bf03aee8985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127469#discussion_r654839307
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -22,30 +22,49 @@
> [...]
> +    version = "1.81";
> +    src = fetchFromGitHub {
> +      owner = "ocornut";
> +      repo = "imgui";
> +      rev = "v${version}";
> +      hash = "sha256-rRkayXk3xz758v6vlMSaUu5fui6NR8Md3njhDB0gJ18=";
> +    };
> +    patch = fetchurl {

This should use fetchpatch.
