From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsero: init at 0.81
Date: Wed, 03 Aug 2022 19:24:15 +0000
Message-ID: <184952.rc937051204@nixpkgs.nixlore.dev>
In-Reply-To: <184952.patch.932204d39fea@nixpkgs.nixlore.dev>
References: <184952@nixpkgs.nixlore.dev> <184952.patch.932204d39fea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184952#discussion_r937051204
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/parsero/default.nix b/pkgs/tools/security/parsero/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "parsero";
> +  version = "0.81";
> +
> +  src = fetchFromGitHub {
> +    owner = "behindthefirewalls";
> +    repo = pname;
> +    rev = "e5b585a19b79426975a825cafa4cc8a353cd267e";

The source is not tagged. Thus, this is fine.
