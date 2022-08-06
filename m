From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: init at 1.3.1
Date: Sat, 06 Aug 2022 13:19:24 +0000
Message-ID: <185214.rc939527842@nixpkgs.nixlore.dev>
In-Reply-To: <185214.rc939185936@nixpkgs.nixlore.dev>
References: <185214@nixpkgs.nixlore.dev> <185214.rc939185936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185214#discussion_r939527842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hatch/default.nix b/pkgs/development/tools/hatch/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "hatch";
> +  version = "1.3.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {

That doesn't matter. We often use fetchFromGitHub for various reasons.
