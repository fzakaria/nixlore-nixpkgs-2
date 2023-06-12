From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixd: init at 1.0.0
Date: Mon, 12 Jun 2023 01:39:32 +0000
Message-ID: <236675.rc1225995988@nixpkgs.nixlore.dev>
In-Reply-To: <236675.patch.51bf16b643df@nixpkgs.nixlore.dev>
References: <236675@nixpkgs.nixlore.dev> <236675.patch.51bf16b643df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236675#discussion_r1225995988
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "nixd";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "nix-community";
> +    repo = pname;

Do not parameterize pname
