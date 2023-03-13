From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysimdjson: 5.0.2
Date: Mon, 13 Mar 2023 22:05:35 +0000
Message-ID: <212882.rc1134663107@nixpkgs.nixlore.dev>
In-Reply-To: <212882.rc1133698769@nixpkgs.nixlore.dev>
References: <212882@nixpkgs.nixlore.dev> <212882.rc1133698769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212882#discussion_r1134663107
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimdjson/default.nix b/pkgs/development/python-modules/pysimdjson/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "pysimdjson";
> +  version = "5.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "TkTech";
> +    repo = pname;
> +    rev = "6b3e58dca8f2c5505e4e90d5083e05c356809022";

They are tagging the source. My bad. 

https://github.com/TkTech/pysimdjson/releases/tag/v5.0.2
