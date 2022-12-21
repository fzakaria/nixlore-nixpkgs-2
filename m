From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Wed, 21 Dec 2022 12:54:34 +0000
Message-ID: <206742.rc1054357876@nixpkgs.nixlore.dev>
In-Reply-To: <206742.patch.dcfdd9d8da7d@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.patch.dcfdd9d8da7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1054357876
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
> @@ -10,6 +10,7 @@
>  , nativeBuildInputs ? []
>  , propagatedBuildInputs ? []
>  , checkInputs ? []
> +, nativeCheckInputs ? []

Unused. You used `nativeInstallCheckInputs` below.
