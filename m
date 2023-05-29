From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snagboot: init at 1.0
Date: Mon, 29 May 2023 21:26:40 +0000
Message-ID: <234535.rc1209562763@nixpkgs.nixlore.dev>
In-Reply-To: <234535.rc1209559262@nixpkgs.nixlore.dev>
References: <234535@nixpkgs.nixlore.dev> <234535.rc1209559262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234535#discussion_r1209562763
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snagboot/default.nix b/pkgs/applications/misc/snagboot/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "snagboot";
> +  version = "1.0";
> +  format = "pyproject";
> +
> +  src = python3.pkgs.fetchPypi {

I used this because we mix python3 and non-python pkgs below.
