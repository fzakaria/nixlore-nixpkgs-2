From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.openllm: init at 0.2.22
Date: Tue, 15 Aug 2023 02:40:43 +0000
Message-ID: <249128.rc1294132476@nixpkgs.nixlore.dev>
In-Reply-To: <249128.patch.041e37abef47@nixpkgs.nixlore.dev>
References: <249128@nixpkgs.nixlore.dev> <249128.patch.041e37abef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249128#discussion_r1294132476
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openllm/default.nix b/pkgs/development/python-modules/openllm/default.nix
> @@ -0,0 +1,194 @@
> [...]
> +    hatch-fancy-pypi-readme
> +    hatch-vcs
> +    hatchling
> +    pythonRelaxDepsHook
> +  ];
> +
> +  pythonRemoveDeps = [
> +    "cuda-python"

why do we need to remove cuda-python ? Is it because it's named differently in nixpkgs ?
(if that is the case, maybe adding a comment about the reason might help the next person understand easier).
