From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Mon, 02 Aug 2021 17:35:55 +0000
Message-ID: <131970.rc681152484@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc681024434@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc681024434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r681152484
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix b/pkgs/development/libraries/physics/fastnlo_toolkit/default.nix
> @@ -15,17 +16,23 @@
> [...]
> -  };
> +  src = fetchFromGitLab {
> +    domain = "gitlab.etp.kit.edu";
> +    owner = "qcd-public";
> +    repo = "fastNLO";
> +    inherit rev;
> +    hash = "sha256-FEKnEnK90tT4BJJ6MLva9lCl3aYzO1YGdx/8Ol2vM7M=";
> +  } + /v2.5/toolkit;

Still no
