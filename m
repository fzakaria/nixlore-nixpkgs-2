From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sosreport: init at 4.3
Date: Sun, 28 Jun 2026 16:00:28 +0000
Message-ID: <170620.rc3488148245@nixpkgs.nixlore.dev>
In-Reply-To: <170620.patch.73468fbcf74e@nixpkgs.nixlore.dev>
References: <170620@nixpkgs.nixlore.dev> <170620.patch.73468fbcf74e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170620#discussion_r3488148245
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/logging/sosreport/default.nix b/pkgs/applications/logging/sosreport/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, buildPythonPackage
> +, fetchFromGitHub
> +, fetchpatch
> +, gettext
> +, pexpect
> +}:
> +
> +buildPythonPackage rec {

Isn't this an application?
