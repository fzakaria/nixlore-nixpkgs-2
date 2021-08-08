From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastnlo_toolkit: 2.3.1pre-2411 -> 2.5.0pre-2823
Date: Sun, 08 Aug 2021 18:40:10 +0000
Message-ID: <131970.rc684813107@nixpkgs.nixlore.dev>
In-Reply-To: <131970.rc681024434@nixpkgs.nixlore.dev>
References: <131970@nixpkgs.nixlore.dev> <131970.rc681024434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131970#discussion_r684813107
X-GitHub-Login: roberth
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

> Then why do we replace pname in URLs all over the place?

I don't think we should.



> Version numbers can be automatically updated

I don't think this package has automatic updating. If someone could make it work for this package, I'd say it's up to them to decide, knowing the technical capabilities of used tooling. Until that point, the discussion has no merit.
