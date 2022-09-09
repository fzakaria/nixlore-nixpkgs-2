From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Fri, 09 Sep 2022 23:19:35 +0000
Message-ID: <190380.rc967536112@nixpkgs.nixlore.dev>
In-Reply-To: <190380.patch.78758c07b6dd@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev> <190380.patch.78758c07b6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#discussion_r967536112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/miniplayer/default.nix b/pkgs/applications/audio/miniplayer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, ueberzug
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "miniplayer";
> +  version = "1.7.0";
> +  format = "pyproject";
> +  disabled = !isPy39;

Please use pythonOlder/pythonAtLeast
