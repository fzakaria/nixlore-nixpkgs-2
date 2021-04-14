From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.surt: init at 0.3.1
Date: Wed, 14 Apr 2021 17:46:23 +0000
Message-ID: <119441.rc613452591@nixpkgs.nixlore.dev>
In-Reply-To: <119441.rc613447588@nixpkgs.nixlore.dev>
References: <119441@nixpkgs.nixlore.dev> <119441.rc613447588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119441#discussion_r613452591
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/surt/default.nix b/pkgs/development/python-modules/surt/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +, tldextract
> +, pytestCheckHook
> +, pytest-cov
> +}:
> +
> +buildPythonPackage rec {
> +  version = "0.3.1";
> +  pname = "surt";

Thank you, I implemented your suggestion.
