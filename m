From: "pallix" <pallix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gp-saml-gui: init at version 0.1
Date: Thu, 13 Apr 2023 14:03:27 +0000
Message-ID: <225888.rc1165578575@nixpkgs.nixlore.dev>
In-Reply-To: <225888.rc1165519551@nixpkgs.nixlore.dev>
References: <225888@nixpkgs.nixlore.dev> <225888.rc1165519551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225888#discussion_r1165578575
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/gp-saml-gui/default.nix b/pkgs/tools/networking/gp-saml-gui/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "gp-saml-gui";
> +  version = "0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "dlenski";
> +    repo = "gp-saml-gui";
> +    rev = "f1fafba";

Fixed, thank you for the help.
