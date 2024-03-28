From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Thu, 28 Mar 2024 08:46:06 +0000
Message-ID: <232557.rc1542527342@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1252356906@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1252356906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1542527342
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "hikari";
> +  version = "2.0.0.dev120";
> +
> +  src = fetchFromGitHub {
> +    owner = "hikari-py";
> +    repo = "hikari";
> +    rev = version;

See https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1542525480
