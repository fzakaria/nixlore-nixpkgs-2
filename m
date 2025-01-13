From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add devcontainer config
Date: Mon, 13 Jan 2025 10:26:17 +0000
Message-ID: <211063.rc1912969040@nixpkgs.nixlore.dev>
In-Reply-To: <211063.rc1545532062@nixpkgs.nixlore.dev>
References: <211063@nixpkgs.nixlore.dev> <211063.rc1545532062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211063#discussion_r1912969040
X-GitHub-Login: SuperSandro2000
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

But this enables the sandbox? Not having the sandbox is not really supported on x86_64-linux.
