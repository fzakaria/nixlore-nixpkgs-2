From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Tue, 18 Jul 2023 22:20:18 +0000
Message-ID: <243220.rc1267353809@nixpkgs.nixlore.dev>
In-Reply-To: <243220.patch.0a473faa8d5c@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev> <243220.patch.0a473faa8d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#discussion_r1267353809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-highlight-selected-word/default.nix b/pkgs/development/python-modules/jupyter-highlight-selected-word/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jcb91";
> +    repo = "jupyter_highlight_selected_word";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-KgM//SIfES46uZySwNR4ZOcolnJORltvThsmEvxXoIs=";
> +  };
> +
> +  pythonImportsCheck = [ "jupyter_highlight_selected_word" ];

The package seems to have no tests, we should disable them with doCheck = false
