From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Thu, 13 Jul 2023 06:14:37 +0000
Message-ID: <242442.rc1262038544@nixpkgs.nixlore.dev>
In-Reply-To: <242442.rc1261585119@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.rc1261585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1262038544
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/edge-runtime/default.nix b/pkgs/development/web/edge-runtime/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +let
> +  pname = "edge-runtime";
> +  version = "1.6.6";
> +in
> +rustPlatform.buildRustPackage {
> +  inherit pname version;

Thank you for the recommendation, but I'll pass on this one, I don't like rec, because you never know what is actually being used and what is not.
