From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Mon, 06 Nov 2023 18:07:09 +0000
Message-ID: <233892.rc1383757357@nixpkgs.nixlore.dev>
In-Reply-To: <233892.patch.b4d847ed27ed@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev> <233892.patch.b4d847ed27ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1383757357
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonsai/default.nix b/pkgs/tools/misc/bonsai/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, hare
> +, hare-ev
> +, hare-json
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bonsai";
> +  version = "1.0.0";

1.0.2 was released by now.
