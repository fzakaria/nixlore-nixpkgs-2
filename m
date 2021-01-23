From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: 0.12.4 -> 0.14.3
Date: Sat, 23 Jan 2021 22:00:34 +0000
Message-ID: <107820.rc563204706@nixpkgs.nixlore.dev>
In-Reply-To: <107820.rc563202686@nixpkgs.nixlore.dev>
References: <107820@nixpkgs.nixlore.dev> <107820.rc563202686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107820#discussion_r563204706
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detect-secrets/default.nix b/pkgs/development/tools/detect-secrets/default.nix
> @@ -1,29 +1,58 @@
> [...]
> +
> +  # # deselect tests which require git setup
> +  # checkPhase = ''
> +  #   PYTHONPATH=$PWD:$PYTHONPATH pytest \
> +  #     --deselect tests/main_test.py: \
> +  #     --deselect tests/pre_commit_hook_test.py:: \
> +  #     --deselect tests/core/baseline_test.py::
> +  # '';

Removed
