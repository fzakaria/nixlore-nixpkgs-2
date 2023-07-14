From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edge-runtime: init at 1.6.7
Date: Fri, 14 Jul 2023 15:34:51 +0000
Message-ID: <242442.rc1263871605@nixpkgs.nixlore.dev>
In-Reply-To: <242442.rc1261585119@nixpkgs.nixlore.dev>
References: <242442@nixpkgs.nixlore.dev> <242442.rc1261585119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242442#discussion_r1263871605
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

Ah, nice to know.
Im testing out nixd at the moment. Ill keep this in mind
