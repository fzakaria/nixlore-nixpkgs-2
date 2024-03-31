From: "jhollowe" <jhollowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add devcontainer config
Date: Sun, 31 Mar 2024 03:26:58 +0000
Message-ID: <211063.rc1545532062@nixpkgs.nixlore.dev>
In-Reply-To: <211063.patch.227c0926cf9d@nixpkgs.nixlore.dev>
References: <211063@nixpkgs.nixlore.dev> <211063.patch.227c0926cf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211063#discussion_r1545532062
X-GitHub-Login: jhollowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.devcontainer/devcontainer.json b/.devcontainer/devcontainer.json
> @@ -0,0 +1,12 @@
> +{
> +  "name": "nixpkgs",
> +  "image": "mcr.microsoft.com/devcontainers/universal:2-linux",
> +  "features": {
> +    "ghcr.io/devcontainers/features/nix:1": {
> +      "multiUser": false

Auto enable flake support by adding `"extraNixConfig": "experimental-features = nix-command flakes",`

Add `"packages": "nixpkgs-fmt,nixd"` to support nix IDE and formatter.
