From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Sun, 28 Mar 2021 18:00:49 +0000
Message-ID: <117545.rc602910551@nixpkgs.nixlore.dev>
In-Reply-To: <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.patch.9063f676b790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r602910551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/tex-match/default.nix b/pkgs/tools/typesetting/tex/tex-match/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "zoeyfyi";
> +    repo = "TeX-Match";
> +    rev = "v${version}";
> +    sha256 = "093wrw4pq1llaivc644r93g96wq5alvh93rdswr6p58zqkqw4zgg";
> +    fetchSubmodules = true;

Submodules found in the git repo seem related to windows builds. Are you sure they are needed for Darwin / Linux builds?
