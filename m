From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Wed, 22 Jun 2022 03:50:37 +0000
Message-ID: <178252.rc903256499@nixpkgs.nixlore.dev>
In-Reply-To: <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r903256499
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hollywood/default.nix b/pkgs/applications/misc/hollywood/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "hollywood";
> +  version = "1.22";
> +
> +  src = fetchFromGitHub {
> +    owner = "dustinkirkland";
> +    repo = "hollywood";
> +    rev = "35275a68c37bbc39d8b2b0e4664a0c2f5451e5f6";

Why this hardcoded rev? The project does not use tags?
