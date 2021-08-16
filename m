From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdin-cli: init at 3.6.4
Date: Mon, 16 Aug 2021 14:51:31 +0000
Message-ID: <133178.rc689607298@nixpkgs.nixlore.dev>
In-Reply-To: <133178.rc686740844@nixpkgs.nixlore.dev>
References: <133178@nixpkgs.nixlore.dev> <133178.rc686740844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133178#discussion_r689607298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/crowdin-cli/default.nix b/pkgs/tools/text/crowdin-cli/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, unzip
> +}:
> +
> +let
> +  pname = "crowdin-cli";
> +  version = "3.6.4";
> +in stdenv.mkDerivation {
> +  inherit pname version;

That doesn't apply to mkDerivation really. It is more useful when writing library functions.

> Why do you prefer using rec?

It is less code.
