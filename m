From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] Clean up contributing documentation
Date: Mon, 14 Aug 2023 16:59:26 +0000
Message-ID: <245243.rc1293736345@nixpkgs.nixlore.dev>
In-Reply-To: <245243.rc1293414224@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev> <245243.rc1293414224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243#discussion_r1293736345
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -107,56 +111,83 @@ This section describes in some detail how changes can be made and proposed with
> [...]
> +Sandboxing is not enabled by default in Nix due to a small performance hit on each build. In pull requests for [nixpkgs](https://github.com/NixOS/nixpkgs/) people are asked to test builds with sandboxing enabled (see `Tested using sandboxing` in the pull request template) because in [Hydra](https://nixos.org/hydra/) sandboxing is also used.
> +
> +Depending if you use NixOS or other platforms you can use one of the following methods to enable sandboxing **before** building the package:
> +
> +- **Globally enable sandboxing on NixOS**: add the following to `configuration.nix`
> +
> +  ```nix
> +  nix.useSandbox = true;

Simple enough, made the change in fd877f5134d74bb08907e5f0db417cab2000b057
